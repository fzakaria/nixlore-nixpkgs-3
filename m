From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos kde5: improve test
Date: Wed, 01 Jun 2016 15:02:52 +0000
Message-ID: <15899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15899
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IceWM is not part of KDE 5 and is now no longer part of the test. KDE 5
applications: Dolphin, System Monitor, and System Settings are started
in this test.

Screen dump:
![image](https://cloud.githubusercontent.com/assets/336631/15714389/9c5c2c4c-281a-11e6-8dab-3e1477abe82e.png)

Dump on latest release:
![image](https://cloud.githubusercontent.com/assets/336631/15714873/a0dc4d68-281c-11e6-8a1c-c9c458a3fb68.png)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15899
base-commit: 5f8d14546b6a5a5df8a4768833497a674083dd8e
