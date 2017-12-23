From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchurl: warn on GitHub/GitLab ref archives
Date: Sat, 23 Dec 2017 03:26:16 +0000
Message-ID: <32999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32999
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchurl` should warn on fetches of ref archives, telling to use `fetchFromGitHub` or `fetchFromGitLab` instead. I'm not sure whether it's better to place warning in the builder or use `lib.warn`, probably having it in the builder would be enough.

See #32997.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32999
