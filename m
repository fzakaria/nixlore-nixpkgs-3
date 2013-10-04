From: "coroa" <coroa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] my-env: pull --norc shell flag out into shell parameter
Date: Fri, 04 Oct 2013 08:09:59 +0000
Message-ID: <1040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1040
X-GitHub-Login: coroa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as zsh's corresponding flag is called --no-rcs, the build environment
couldn't be configured to use zsh at all.

even then the custom PS1 won't work on zsh, but it's usable enough.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1040
base-commit: 81ef604ae037925ae23133df140a2c38026f530a
