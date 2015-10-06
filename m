From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] python packages updates: numpy, scipy, scikit-learn, pyflakes
Date: Tue, 06 Oct 2015 15:28:50 +0000
Message-ID: <10255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10255
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 1.9.3 Python 3.5 is supported. This PR updates to 1.10.0 and enables numpy for Python 3.5.
numpy worked for me with all interpreter versions. I didn't check its dependents though with `nox-review wip`.

It might happen though that packages depending on numpy 1.10.0 will fail, especially when using Python 3.5.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10255
base-commit: a6c3837e392f5f85fdd925670781eb68a56e203b
