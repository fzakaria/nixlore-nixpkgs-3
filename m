From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby packages installed in system env step on each other
Date: Fri, 28 Oct 2016 13:56:45 +0000
Message-ID: <18778.c256926480@nixpkgs.nixlore.dev>
In-Reply-To: <18778@nixpkgs.nixlore.dev>
References: <18778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18778#issuecomment-256926480
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing this when trying to install any two `bundlerEnv` packages with `nix-env -i` (or one that way and one in `systemPackages`).
