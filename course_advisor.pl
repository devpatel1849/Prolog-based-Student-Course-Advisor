:- use_module(library(http/json)).

% ---------------- COURSES ----------------
% course(ID, Name, MinPct, Interests, Goals).
course(c1, "Intro to Machine Learning", 50, [ai, data_science], [ml_engineer, research]).
course(c2, "Deep Learning", 65, [ai], [ml_engineer, researcher]).
course(c3, "Natural Language Processing", 60, [ai], [nlp_engineer, research]).
course(c4, "Web Development Basics", 40, [web], [web_dev]).
course(c5, "Advanced Web Frameworks", 55, [web], [web_dev, fullstack]).
course(c6, "Database Systems", 45, [data], [db_admin, data_engineer]).
course(c7, "Big Data Analytics", 60, [data_science], [data_engineer, analyst]).
course(c8, "Cloud Computing", 50, [cloud], [cloud_architect, devops]).
course(c9, "Cyber Security", 55, [security], [security_engineer]).
course(c10, "Computer Networks", 40, [networking], [network_admin]).
course(c11, "Operating Systems", 40, [systems], [sys_admin]).
course(c12, "Software Engineering", 45, [software], [developer]).
course(c13, "Mobile App Development", 50, [mobile], [android_dev, ios_dev]).
course(c14, "Artificial Intelligence Ethics", 50, [ai], [policy, research]).
course(c15, "Robotics", 65, [ai, electronics], [robotics_engineer]).
course(c16, "IoT Systems", 55, [iot], [iot_engineer, embedded_dev]).
course(c17, "Blockchain Basics", 50, [blockchain], [blockchain_dev]).
course(c18, "Game Development", 45, [graphics, software], [game_dev]).
course(c19, "UI/UX Design", 40, [design], [uiux_designer]).
course(c20, "Data Visualization", 50, [data_science, design], [analyst, bi_engineer]).
course(c21, "Software Testing", 40, [software], [qa_engineer]).
course(c22, "Compiler Design", 60, [systems], [research, developer]).
course(c23, "Digital Signal Processing", 60, [electronics], [research, dsp_engineer]).
course(c24, "Quantum Computing Basics", 70, [ai, physics], [research]).
course(c25, "Entrepreneurship in Tech", 35, [management], [entrepreneur]).
course(c26, "DevOps Practices", 55, [cloud, software], [devops]).
course(c27, "Ethical Hacking", 60, [security], [security_engineer]).
course(c28, "Parallel Computing", 65, [systems], [research, hpc_engineer]).
course(c29, "Computer Graphics", 50, [graphics], [animation, game_dev]).
course(c30, "AI for Healthcare", 65, [ai, biology], [healthcare_ai]).

% ---------------- RULES ----------------
recommend(Percentage, Interests, Goals, ID, Name, Notes) :-
    course(ID, Name, MinPct, CInterests, CGoals),
    Percentage >= MinPct,
    (member(I, Interests), member(I, CInterests)),
    (member(G, Goals), member(G, CGoals)),
    format(atom(Notes), "MinPct: ~w; Interests: ~w; CareerPaths: ~w", [MinPct, CInterests, CGoals]).

% ---------------- JSON EXPORT ----------------
recommend_json(Percentage, Interests, Goals) :-
    findall(
        json{id:ID, title:Name, notes:Notes},
        recommend(Percentage, Interests, Goals, ID, Name, Notes),
        Results
    ),
    ( Results = [] ->
        % fallback courses
        Fallback = [
            json{id:"c101", title:"General Computer Science", notes:"Open for all students"},
            json{id:"c102", title:"Introduction to Programming", notes:"No prerequisites"}
        ],
        Final = Fallback
    ; Final = Results ),
    atom_json_term(Atom, Final, []),
    writeln(Atom).
