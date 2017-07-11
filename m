From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] faker: 0.0.4 -> 0.7.17 (and related changes)
Date: Tue, 11 Jul 2017 00:22:21 +0000
Message-ID: <27106.c314286917@nixpkgs.nixlore.dev>
In-Reply-To: <27106@nixpkgs.nixlore.dev>
References: <27106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27106#issuecomment-314286917
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus Is it possible that you're using a different version of `nix`? What happens when you run `nix-env -qaPf . --out-path` on `master`? That's how `nox` is producing the above error, I get the message:
```
error: attribute ‘webkitgtk24x’ missing, at /home/siddharthist/code/nixpkgs/pkgs/development/haskell-modules/hackage-packages.nix:202442:10
```
