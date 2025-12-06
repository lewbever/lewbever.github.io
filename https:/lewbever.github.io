<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Lewis Bever | Professional Portfolio</title>
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <meta
    name="description"
    content="Personal professional website and portfolio of Lewis Bever – running industry professional, communicator, and community builder."
  />
  <style>
    :root {
      --bg: #ffffff;
      --bg-alt: #f5f7fa;
      --text: #1f2933;
      --muted: #6b7280;
      --accent: #0b7a5c;
      --accent-soft: #d1fae5;
      --border: #e5e7eb;
      --shadow-soft: 0 10px 30px rgba(15, 23, 42, 0.08);
      --radius-lg: 16px;
      --radius-full: 999px;
      --max-width: 1000px;
    }

    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
    }

    body {
      font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI",
        sans-serif;
      background: var(--bg-alt);
      color: var(--text);
      line-height: 1.6;
    }

    a {
      color: var(--accent);
      text-decoration: none;
    }

    a:hover {
      text-decoration: underline;
    }

    header {
      background: var(--bg);
      border-bottom: 1px solid var(--border);
      position: sticky;
      top: 0;
      z-index: 20;
      backdrop-filter: blur(10px);
    }

    .nav {
      max-width: var(--max-width);
      margin: 0 auto;
      padding: 0.75rem 1.25rem;
      display: flex;
      align-items: center;
      justify-content: space-between;
    }

    .nav-left {
      display: flex;
      align-items: center;
      gap: 0.5rem;
      font-weight: 600;
    }

    .nav-left span {
      font-size: 0.9rem;
      color: var(--muted);
      font-weight: 400;
    }

    .nav-links {
      display: flex;
      gap: 1rem;
      font-size: 0.95rem;
    }

    .nav-links a {
      padding: 0.25rem 0.75rem;
      border-radius: var(--radius-full);
      text-decoration: none;
      color: var(--muted);
    }

    .nav-links a:hover {
      background: #e5f4ef;
      color: var(--accent);
    }

    main {
      max-width: var(--max-width);
      margin: 0 auto;
      padding: 1.5rem 1.25rem 2.5rem;
    }

    /* Hero / Intro */
    .hero {
      display: grid;
      grid-template-columns: minmax(0, 3fr) minmax(0, 2fr);
      gap: 2rem;
      align-items: center;
      margin: 1.5rem 0 2rem;
    }

    .hero-text h1 {
      font-size: clamp(2.1rem, 3vw, 2.6rem);
      margin-bottom: 0.5rem;
    }

    .hero-text h1 span {
      color: var(--accent);
    }

    .hero-text p.lead {
      color: var(--muted);
      margin-bottom: 1rem;
      max-width: 32rem;
    }

    .hero-tags {
      display: flex;
      flex-wrap: wrap;
      gap: 0.5rem;
      margin-bottom: 1.25rem;
    }

    .tag {
      background: var(--accent-soft);
      color: var(--accent);
      padding: 0.2rem 0.8rem;
      border-radius: var(--radius-full);
      font-size: 0.8rem;
      font-weight: 500;
    }

    .hero-actions {
      display: flex;
      flex-wrap: wrap;
      gap: 0.75rem;
      margin-top: 0.75rem;
    }

    .btn-primary,
    .btn-ghost {
      border-radius: var(--radius-full);
      padding: 0.55rem 1.15rem;
      font-size: 0.9rem;
      font-weight: 500;
      border: 1px solid transparent;
      cursor: pointer;
      text-decoration: none;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 0.4rem;
    }

    .btn-primary {
      background: var(--accent);
      color: #ffffff;
      box-shadow: var(--shadow-soft);
    }

    .btn-primary:hover {
      filter: brightness(1.05);
    }

    .btn-ghost {
      background: transparent;
      border-color: var(--border);
      color: var(--muted);
    }

    .btn-ghost:hover {
      background: #e5f4ef;
      border-color: #c7ece1;
      color: var(--accent);
    }

    .hero-photo-wrapper {
      display: flex;
      justify-content: center;
    }

    .hero-photo {
      width: 220px;
      height: 220px;
      border-radius: 32px;
      background: linear-gradient(145deg, #e5f4ef, #ffffff);
      box-shadow: var(--shadow-soft);
      display: flex;
      align-items: center;
      justify-content: center;
      overflow: hidden;
      position: relative;
    }

    .hero-photo img {
      width: 100%;
      height: 100%;
      object-fit: cover;
    }

    .hero-photo-placeholder {
      text-align: center;
      padding: 1rem;
      color: var(--muted);
      font-size: 0.9rem;
    }

    .hero-photo-placeholder span {
      display: block;
      font-weight: 600;
      margin-bottom: 0.25rem;
      color: var(--accent);
    }

    /* Sections */
    section {
      margin-bottom: 2.25rem;
    }

    section h2 {
      font-size: 1.3rem;
      margin-bottom: 0.75rem;
    }

    section p.section-intro {
      color: var(--muted);
      font-size: 0.95rem;
      margin-bottom: 1.25rem;
    }

    /* Skills */
    .skills-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
      gap: 0.85rem;
    }

    .skill-chip {
      background: var(--bg);
      border-radius: var(--radius-lg);
      border: 1px solid var(--border);
      padding: 0.7rem 0.9rem;
      font-size: 0.9rem;
      display: flex;
      align-items: center;
      justify-content: space-between;
    }

    .skill-label {
      font-weight: 500;
    }

    .skill-tagline {
      font-size: 0.8rem;
      color: var(--muted);
    }

    /* Portfolio */
    .portfolio-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
      gap: 1.25rem;
    }

    .project-card {
      background: var(--bg);
      border-radius: var(--radius-lg);
      padding: 1rem;
      border: 1px solid var(--border);
      box-shadow: var(--shadow-soft);
    }

    .project-title {
      font-weight: 600;
      margin-bottom: 0.2rem;
    }

    .project-role {
      font-size: 0.85rem;
      color: var(--muted);
      margin-bottom: 0.5rem;
    }

    .project-desc {
      font-size: 0.9rem;
      margin-bottom: 0.5rem;
    }

    .project-meta {
      font-size: 0.8rem;
      color: var(--muted);
      margin-bottom: 0.35rem;
    }

    .project-links a {
      font-size: 0.85rem;
      margin-right: 0.6rem;
    }

    /* About */
    .about-body {
      background: var(--bg);
      border-radius: var(--radius-lg);
      padding: 1rem 1.1rem;
      border: 1px solid var(--border);
    }

    .about-body p + p {
      margin-top: 0.75rem;
    }

    .about-meta {
      display: flex;
      flex-wrap: wrap;
      gap: 1.5rem;
      margin-top: 1rem;
      font-size: 0.9rem;
    }

    .about-meta div span {
      display: block;
      font-size: 0.8rem;
      text-transform: uppercase;
      letter-spacing: 0.06em;
      color: var(--muted);
      margin-bottom: 0.2rem;
    }

    /* Contact */
    .contact-layout {
      display: grid;
      grid-template-columns: minmax(0, 2fr) minmax(0, 1.5fr);
      gap: 1.5rem;
    }

    form {
      background: var(--bg);
      border-radius: var(--radius-lg);
      padding: 1rem 1.1rem;
      border: 1px solid var(--border);
    }

    label {
      font-size: 0.85rem;
      font-weight: 500;
      display: block;
      margin-bottom: 0.25rem;
    }

    input,
    textarea {
      width: 100%;
      border-radius: 10px;
      border: 1px solid var(--border);
      padding: 0.5rem 0.6rem;
      font-size: 0.9rem;
      font-family: inherit;
      margin-bottom: 0.75rem;
    }

    input:focus,
    textarea:focus {
      outline: 2px solid var(--accent-soft);
      border-color: var(--accent);
    }

    textarea {
      resize: vertical;
      min-height: 110px;
    }

    .contact-info-card {
      background: var(--bg);
      border-radius: var(--radius-lg);
      padding: 1rem 1.1rem;
      border: 1px solid var(--border);
      font-size: 0.9rem;
    }

    .contact-info-card p {
      margin-bottom: 0.6rem;
    }

    .contact-list {
      list-style: none;
      padding-left: 0;
    }

    .contact-list li {
      margin-bottom: 0.35rem;
    }

    footer {
      text-align: center;
      font-size: 0.8rem;
      color: var(--muted);
      padding: 1.5rem 0 1rem;
    }

    /* Responsive */
    @media (max-width: 768px) {
      .hero {
        grid-template-columns: minmax(0, 1fr);
      }

      .hero-photo-wrapper {
        order: -1;
      }

      .contact-layout {
        grid-template-columns: minmax(0, 1fr);
      }

      .nav-links {
        display: none;
      }

      main {
        padding-inline: 1rem;
      }
    }
  </style>
</head>
<body>
  <header>
    <nav class="nav">
      <div class="nav-left">
        Lewis Bever
        <span>Running | Communication | Community</span>
      </div>
      <div class="nav-links">
        <a href="#intro">Home</a>
        <a href="#skills">Skills</a>
        <a href="#portfolio">Portfolio</a>
        <a href="#about">About</a>
        <a href="#contact">Contact</a>
      </div>
    </nav>
  </header>

  <main>
    <!-- INTRO / HERO -->
    <section id="intro" class="hero">
      <div class="hero-text">
        <h1>Hi, I'm <span>Lewis Bever</span>.</h1>
        <p class="lead">
          I’m a running industry professional and Communications graduate who
          builds community through specialty retail, storytelling, and
          endurance sports. My career goal is to work in brand, field, or
          community marketing for a performance-focused company in the running
          or outdoor space.
        </p>

        <div class="hero-tags">
          <div class="tag">Running Industry</div>
          <div class="tag">Community Building</div>
          <div class="tag">Brand Storytelling</div>
          <div class="tag">Nutrition & Wellness</div>
        </div>

        <div class="hero-actions">
          <a href="#portfolio" class="btn-primary">View Portfolio</a>
          <a href="#contact" class="btn-ghost">Contact Me</a>
        </div>
      </div>

      <div class="hero-photo-wrapper">
        <div class="hero-photo">
          <!-- Replace this placeholder with your real profile image -->
          <!-- Example: <img src="images/lewis-headshot.jpg" alt="Lewis Bever headshot" /> -->
          <div class="hero-photo-placeholder">
            <span>Profile Photo</span>
            Add a professional headshot or running lifestyle photo here
            for a more personal touch.
          </div>
        </div>
      </div>
    </section>

    <!-- SKILLS -->
    <section id="skills">
      <h2>Core Skills & Areas of Expertise</h2>
      <p class="section-intro">
        I combine communication training, hands-on retail experience, and
        endurance athletics to help brands connect authentically with their
        communities.
      </p>
      <div class="skills-grid">
        <div class="skill-chip">
          <div class="skill-label">Specialty Run Retail</div>
          <div class="skill-tagline">Gait analysis • Product fit</div>
        </div>
        <div class="skill-chip">
          <div class="skill-label">Community Event Management</div>
          <div class="skill-tagline">Group runs • Collaborations</div>
        </div>
        <div class="skill-chip">
          <div class="skill-label">Brand & Storytelling</div>
          <div class="skill-tagline">Content • Messaging</div>
        </div>
        <div class="skill-chip">
          <div class="skill-label">Social Media & Promotion</div>
          <div class="skill-tagline">Campaigns • Reels • IG</div>
        </div>
        <div class="skill-chip">
          <div class="skill-label">Nutrition & Wellness Literacy</div>
          <div class="skill-tagline">Comm + Nutrition minor</div>
        </div>
        <div class="skill-chip">
          <div class="skill-label">Leadership & Coaching</div>
          <div class="skill-tagline">Run club • Mentoring</div>
        </div>
      </div>
    </section>

    <!-- PORTFOLIO -->
    <section id="portfolio">
      <h2>Portfolio & Selected Work</h2>
      <p class="section-intro">
        A sample of projects and roles that reflect my experience across
        retail, community-building, and communication.
      </p>

      <div class="portfolio-grid">
        <!-- Project 1 -->
        <article class="project-card">
          <div class="project-title">Runner's Corner – Specialty Run Retail</div>
          <div class="project-role">Sales Associate • Orem, UT</div>
          <p class="project-desc">
            Fit athletes for performance footwear and gear using gait analysis
            and in-depth product knowledge. Supported demo runs and brand
            activations with partners like Altra and HOKA.
          </p>
          <p class="project-meta">
            Role: Customer experience, product education, event support
          </p>
          <p class="project-meta">
            Focus: Footwear fit, injury prevention, community relationships
          </p>
        </article>

        <!-- Project 2 -->
        <article class="project-card">
          <div class="project-title">001.running – Community Run Club</div>
          <div class="project-role">Founder & Event Director • Orem, UT</div>
          <p class="project-desc">
            Created and grew a community run club that hosted weekly runs and
            partnered with local businesses. Organized collaborations,
            giveaways, and social media promotions that welcomed 100+ runners.
          </p>
          <p class="project-meta">
            Role: Founder, event planner, social media coordinator
          </p>
          <p class="project-meta">
            Skills: Community engagement, partnerships, brand storytelling
          </p>
          <div class="project-links">
            <!-- Replace with real links if available -->
            <!-- <a href="https://instagram.com/001.running" target="_blank">Instagram</a> -->
          </div>
        </article>

        <!-- Project 3 -->
        <article class="project-card">
          <div class="project-title">Cowboy Cadence / Runner's Candy</div>
          <div class="project-role">
            Brand Concept & Product Development (Course + Real-World)
          </div>
          <p class="project-desc">
            Developed a trail-running lifestyle brand and endurance supplement
            concept combining performance nutrition with creative branding.
            Worked on positioning, audience, product formula, and messaging.
          </p>
          <p class="project-meta">
            Role: Brand strategist, concept creator, researcher
          </p>
          <p class="project-meta">
            Skills: Market research, positioning, nutrition communication
          </p>
        </article>

        <!-- Project 4 -->
        <article class="project-card">
          <div class="project-title">Academic & Communication Projects</div>
          <div class="project-role">B.A. Communication • Minor in Nutrition</div>
          <p class="project-desc">
            Completed projects across interpersonal communication, social
            media strategy, and nutrition education—including podcast
            episodes, research papers, and campaign plans. These works combine
            evidence-based research with storytelling.
          </p>
          <p class="project-meta">
            Skills: Research, writing, public speaking, digital content
          </p>
          <div class="project-links">
            <!-- You can link to PDFs, Google Drive, or GitHub here -->
            <!-- <a href="YOUR_LINK_HERE" target="_blank">View Sample</a> -->
          </div>
        </article>
      </div>
    </section>

    <!-- ABOUT ME -->
    <section id="about">
      <h2>About Me</h2>
      <p class="section-intro">
        A bit more about my story, background, and what motivates me.
      </p>

      <div class="about-body">
        <p>
          I’m a lifelong runner and communicator who believes the best
          experiences happen when community, performance, and storytelling come
          together. Whether I’m helping someone find the right shoe at
          Runner’s Corner or welcoming a new runner to a group workout, my goal
          is always the same: help people feel confident, included, and
          supported.
        </p>
        <p>
          I recently completed my B.A. in Communication with a minor in
          Nutrition at Utah Valley University (GPA 3.75). My coursework and
          projects have focused on interpersonal communication, social media
          strategy, and health messaging, which I’ve combined with real-world
          experience in run specialty retail and community event management.
        </p>
        <p>
          I’m passionate about the running and outdoor industry—not just for
          the performance side, but for the way it brings people together and
          shapes identities. Over the long term, I aim to work with brands that
          value authenticity, sustainability, and athlete storytelling, helping
          them build deeper relationships with their communities.
        </p>

        <div class="about-meta">
          <div>
            <span>Education</span>
            B.A. Communication, Utah Valley University (Dec 2025)<br />
            Minor in Nutrition
          </div>
          <div>
            <span>Awards & Achievements</span>
            Boston Marathon Finisher • 100 Mile Ultra Finisher<br />
            Academic Scholarship Recipient • Run Specialty Sales Associate of the Year
          </div>
          <div>
            <span>Languages</span>
            English • Spanish • Patwa (Jamaican Creole)
          </div>
        </div>
      </div>
    </section>

    <!-- CONTACT -->
    <section id="contact">
      <h2>Contact</h2>
      <p class="section-intro">
        For opportunities, collaborations, or questions, feel free to reach
        out using the form below or through my professional profiles.
      </p>

      <div class="contact-layout">
        <form>
          <label for="name">Name</label>
          <input id="name" type="text" placeholder="Your name" />

          <label for="email">Email</label>
          <input id="email" type="email" placeholder="you@example.com" />

          <label for="message">Message</label>
          <textarea
            id="message"
            placeholder="How can I help?"
          ></textarea>

          <button type="submit" class="btn-primary">Send Message</button>
        </form>

        <div class="contact-info-card">
          <p>
            Prefer email or social media? You can also connect with me here:
          </p>
          <ul class="contact-list">
            <li>
              <strong>Email:</strong>
              <a href="mailto:lewbever@gmail.com">lewbever@gmail.com</a>
            </li>
            <li>
              <strong>LinkedIn:</strong>
              <!-- Replace with your real LinkedIn URL -->
              <a href="https://www.linkedin.com" target="_blank"
                >linkedin.com/in/your-profile</a
              >
            </li>
            <li>
              <strong>Instagram (Professional):</strong>
              <!-- Replace with your real IG handle or remove -->
              <a href="https://www.instagram.com" target="_blank"
                >@lewbever</a
              >
            </li>
          </ul>
          <p style="margin-top: 0.5rem;">
            Based in Vineyard / Orem, Utah. Open to remote or
            location-flexible opportunities in the running and outdoor
            industry.
          </p>
        </div>
      </div>
    </section>
  </main>

  <footer>
    © <span id="year"></span> Lewis Bever. All rights reserved.
  </footer>

  <script>
    // Set current year in footer
    document.getElementById("year").textContent =
      new Date().getFullYear();
  </script>
</body>
</html>
