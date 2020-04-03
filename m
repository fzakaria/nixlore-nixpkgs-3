From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quaternion: update, libquotient: init
Date: Fri, 03 Apr 2020 12:21:34 +0000
Message-ID: <84160.c608403142@nixpkgs.nixlore.dev>
In-Reply-To: <84160@nixpkgs.nixlore.dev>
References: <84160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84160#issuecomment-608403142
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error was:
```
error: while evaluating 'callPackageWith' at /home/phoenix/.cache/nixpkgs-review/pr-84160/nixpkgs/lib/customisation.nix:117:35, called from /home/phoenix/.cache/nixpkgs-review/pr-84160/nixpkgs/pkgs/top-level/all-packages.nix:1234:12:
while evaluating 'makeOverridable' at /home/phoenix/.cache/nixpkgs-review/pr-84160/nixpkgs/lib/customisation.nix:67:24, called from /home/phoenix/.cache/nixpkgs-review/pr-84160/nixpkgs/lib/customisation.nix:121:8:
undefined variable 'version' at /home/phoenix/.cache/nixpkgs-review/pr-84160/nixpkgs/pkgs/applications/networking/instant-messengers/quaternion/default.nix:22:14
```
Note that this removes quaternion-git, which should probably point to quaternion.
