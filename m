From: "pasunboneleve" <pasunboneleve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] pythonPackages.pytest-watch: init at 4.2.0
Date: Fri, 14 Jun 2019 02:35:20 +0000
Message-ID: <63007.c501945780@nixpkgs.nixlore.dev>
In-Reply-To: <63007@nixpkgs.nixlore.dev>
References: <63007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63007#issuecomment-501945780
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done. I'm going to push the changes as you requested, but I can't build locally without `with pythonPackages;`:
```bash
 $ nix-build -A pythonPackages.pytest-watch                                             
error: undefined variable 'pytest' at /home/dmvianna/sandbox/nixes/nixpkgs/pkgs/development/python-modules/pytest-watch/default.nix:20:19
```
