From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Customizing myEnvFun environment
Date: Thu, 27 Nov 2014 13:03:22 +0000
Message-ID: <5153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5153
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the proper way to customize an environment created by myEnvFun? For example, running `load-env-foo` changes my PS1 and unset my shell aliases. This behavior is different from using `nix-shelll`, isn't it? Because with `nix-shell` everything works as expected. It saves my shell environment like PS1 and aliases.

Should I simply `source ~/.bashrc` inside my myEnvFun environment? However, even this approach doesn't fix all "issues" (like the missing `__git_ps1` function to get the current git branch I'm working on)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5153
