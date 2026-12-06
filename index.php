
<?php
require_once 'functions.php';
require_once 'functions.php';

$featuredCourses = [
    [
        "title" => "Web Development Basics",
        "description" => "Learn HTML, CSS and the basics of building websites.",
        "image" => "https://images.unsplash.com/photo-1516321318423-f06f85e504b3?auto=format&fit=crop&w=800&q=80",
        "alt" => "Laptop used for web development",
        "category" => [
            "Level" => "Beginner",
            "Length" => "6 weeks"
        ]
    ],

    [
        "title" => "Python Programming",
        "description" => "Understand programming concepts and write Python code.",
        "image" => "https://images.unsplash.com/photo-1515879218367-8466d910aaa4?auto=format&fit=crop&w=800&q=80",
        "alt" => "Computer screen displaying programming code",
        "category" => [
            "Level" => "Beginner",
            "Length" => "4 weeks"
        ]
    ],

    [
        "title" => "Database Management",
        "description" => "Learn how to store, manage and organize data.",
        "image" => "https://images.unsplash.com/photo-1544383835-bda2bc66a55d?auto=format&fit=crop&w=800&q=80",
        "alt" => "Database information displayed on a screen",
        "category" => [
            "Level" => "Intermediate",
            "Length" => "5 weeks"
        ]
    ],

    [
        "title" => "Advanced Web Design",
        "description" => "Improve your website design and layout skills.",
        "image" => "https://images.unsplash.com/photo-1498050108023-c5249f4df085?auto=format&fit=crop&w=800&q=80",
        "alt" => "Developer working on a computer",
        "category" => [
            "Level" => "Advanced",
            "Length" => "4 weeks"
        ]
    ]
];

$beginnerCourses = getCoursesByLevel($featuredCourses, "Beginner");

$courseSummaries = getCourseSummaries($featuredCourses);

$totalWeeks = getTotalWeeks($featuredCourses);

?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>LearnSpace | Student Learning Hub</title>

    <link rel="stylesheet" href="style.css">
</head>

<body>

    <!-- Header and Navigation -->

    <header>
        <nav class="navbar">

            <h2 class="logo">LearnSpace</h2>

            <ul class="nav-links">
                <li><a href="#home">Home</a></li>
                <li><a href="#courses">Courses</a></li>
                <li><a href="#resources">Resources</a></li>
                <li><a href="#media">Media</a></li>
                <li><a href="#tips">Study Tips</a></li>
            </ul>

        </nav>
    </header>


    <main>

        <!-- Hero Section -->

        <section class="hero" id="home">

            <div class="hero-text">

                <p>YOUR STUDENT LEARNING HUB</p>

                <h1>Learn smarter.<br>Grow further.</h1>

                <p>
                    Discover learning materials, explore subjects
                    and develop new skills at your own pace.
                </p>

                <a href="#courses" class="button">Explore Courses</a>

            </div>

            <figure class="hero-image">

                <img src="https://images.unsplash.com/photo-1503676260728-1c00da094a0b?auto=format&fit=crop&w=1000&q=80"
                     alt="Students learning together">

                <figcaption>Learning is a journey.</figcaption>

            </figure>

        </section>


        <!-- All Courses: PHP Foreach Loop -->

        <section class="section" id="courses">

            <p class="small-heading">EXPLORE AND LEARN</p>

            <h2>Explore Our Courses</h2>

            <p>Choose a subject and start learning something new.</p>

            <div class="course-grid">

                <?php foreach ($featuredCourses as $course): ?>

                    <article class="course-card">

                        <img src="<?= $course["image"] ?>"
                             alt="<?= $course["alt"] ?>">

                        <div class="card-content">

                            <h3><?= $course["title"] ?></h3>

                            <p><?= $course["description"] ?></p>

                            <p>
                                Level: <?= $course["category"]["Level"] ?>
                            </p>

                            <p>
                                Duration: <?= formatDuration((int) $course["category"]["Length"]) ?>
                            </p>

                        </div>

                    </article>

                <?php endforeach; ?>

            </div>

        </section>


        <!-- Beginner Courses: Array Filter -->

        <section class="section resources">

            <p class="small-heading">START YOUR JOURNEY</p>

            <h2>Beginner Courses</h2>

            <p>These courses are suitable for beginners.</p>

            <div class="course-grid">

                <?php foreach ($beginnerCourses as $course): ?>

                    <article class="course-card">

                        <img src="<?= $course["image"] ?>"
                             alt="<?= $course["alt"] ?>">

                        <div class="card-content">

                            <h3><?= $course["title"] ?></h3>

                            <p><?= $course["description"] ?></p>

                            <p>Category: <?= $course["category"]["Level"] ?></p>

                        </div>

                    </article>

                <?php endforeach; ?>

            </div>

        </section>


        <!-- Course Summaries: Array Map -->

        <section class="section">

            <p class="small-heading">COURSE INFORMATION</p>

            <h2>Course at a Glance</h2>

            <ul>

                <?php foreach ($courseSummaries as $summary): ?>

                    <li><?= $summary ?></li>

                <?php endforeach; ?>

            </ul>

            <!-- Array Reduce -->

            <h3>Total Study Time</h3>

            <p>Total study time: <?= $totalWeeks ?> weeks</p>

        </section>


        <!-- Learning Resources -->

        <section class="section" id="resources">

            <p class="small-heading">STUDY MATERIALS</p>

            <h2>Useful Resources</h2>

            <div class="resource-grid">

                <article class="resource-card">

                    <h3>Study Notes</h3>

                    <p>
                        Read organized notes and explanations
                        to understand important topics.
                    </p>

                </article>

                <article class="resource-card">

                    <h3>Practice Questions</h3>

                    <p>
                        Test your knowledge with practice exercises
                        and questions.
                    </p>

                </article>

                <article class="resource-card">

                    <h3>Online Learning</h3>

                    <p>
                        Discover useful websites and educational platforms.
                    </p>

                </article>

            </div>

        </section>


        <!-- Multimedia Section -->

        <section class="section" id="media">

            <p class="small-heading">LEARN THROUGH MEDIA</p>

            <h2>Multimedia Learning</h2>

            <div class="media-grid">

                <article class="media-card">

                    <h3>Educational Video</h3>

                    <p>Watch an educational video.</p>

                    <video controls>

                        <source src="https://www.w3schools.com/html/mov_bbb.mp4"
                                type="video/mp4">

                    </video>

                </article>

                <article class="media-card">

                    <h3>Learning Audio</h3>

                    <p>Listen while reading or studying.</p>

                    <audio controls>

                        <source src="https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3"
                                type="audio/mpeg">

                    </audio>

                </article>

            </div>

        </section>


        <!-- Study Tips -->

        <section class="section tips" id="tips">

            <div>

                <p class="small-heading">STUDY SMARTER</p>

                <h2>Better Study Habits</h2>

                <p>
                    Build simple habits to improve your learning
                    and make your study sessions productive.
                </p>

                <ul>

                    <li>Plan your study time.</li>
                    <li>Take regular breaks.</li>
                    <li>Review your notes.</li>
                    <li>Practice what you learn.</li>
                    <li>Avoid distractions.</li>

                </ul>

            </div>

            <figure>

                <img src="https://images.unsplash.com/photo-1434030216411-0b793f4b4173?auto=format&fit=crop&w=900&q=80"
                     alt="Student studying with books and notebook">

                <figcaption>Consistency helps you improve.</figcaption>

            </figure>

        </section>


        <!-- Main Content and Sidebar -->

        <section class="section page-layout">

            <article class="main-content">

                <h2>Learning Beyond the Classroom</h2>

                <p>
                    Education is not limited to classrooms and textbooks.
                    Explore new ideas, learn different skills and
                    continue your learning journey.
                </p>

            </article>

            <aside class="sidebar">

                <h3>Useful Websites</h3>

                <ul>

                    <li><a href="https://www.khanacademy.org/">Khan Academy</a></li>

                    <li><a href="https://www.w3schools.com/">W3Schools</a></li>

                    <li><a href="https://www.coursera.org/">Coursera</a></li>

                    <li><a href="https://www.edx.org/">edX</a></li>

                </ul>

                <h3>Daily Reminder</h3>

                <p>Take 20 minutes today to learn something new.</p>

            </aside>

        </section>

    </main>


    <!-- Footer -->

    <footer class="footer">

        <h2>LearnSpace</h2>

        <p>Your space to learn, explore and grow.</p>

        <ul class="footer-links">

            <li><a href="#home">Home</a></li>

            <li><a href="#courses">Courses</a></li>

            <li><a href="#resources">Resources</a></li>

            <li><a href="#tips">Study Tips</a></li>

        </ul>

        <p>© 2026 LearnSpace | Student Learning Platform</p>

    </footer>

</body>
</html>
