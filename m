From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] upass: init at 0.1.2
Date: Mon, 07 Sep 2015 09:31:09 +0000
Message-ID: <9690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9690
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upass is a frontend for "pass". Dependencies are packaged within this PR.

I build the package and tested it. Works for me. I tried to put the dependencies of "upass" into the `buildInputs` but it only worked with them in the `propagatedBuildInputs`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9690
base-commit: 7a2c69c7856ead30890b9e6d0ea6daa57fe8af69
