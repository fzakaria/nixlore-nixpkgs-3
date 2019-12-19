From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.haas-nabucasa: init at 0.29
Date: Thu, 19 Dec 2019 08:07:10 +0000
Message-ID: <75876.c567381821@nixpkgs.nixlore.dev>
In-Reply-To: <75876@nixpkgs.nixlore.dev>
References: <75876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75876#issuecomment-567381821
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you have snitun changes in the pythonPackages.haas-nabucasa commit do the following to fix:
```
git reset HEAD~2 # un-commit last 2 commits, and put in unstaged
git add pkgs/development/python-modules/snitun/default.nix
git commit -m "pythonPackages.snitun: init at 0.20"
git add pkgs/development/python-modules/snitun/default.nix
git commit -m "pythonPackages.haas-nabucasa: init at 0.29"
git push <fork> <branch> --force
```
