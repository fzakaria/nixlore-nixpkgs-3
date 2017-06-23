From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strange newline in output of nix-env, and nix-build
Date: Fri, 23 Jun 2017 17:48:41 +0000
Message-ID: <26685.c310730568@nixpkgs.nixlore.dev>
In-Reply-To: <26685@nixpkgs.nixlore.dev>
References: <26685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26685#issuecomment-310730568
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this happens if you use the unstable version of nix with a stable daemon. If your daemon is version 1.11, try upgrading it (careful! Downgrading after that will be a bit of a pain because of database schema incompatibilities) or downgrading the nix that you use (safe).
