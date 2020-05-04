From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.03] re2c: 1.2.1 -> 1.3 + patch
Date: Mon, 04 May 2020 15:42:50 +0000
Message-ID: <86447.c623541376@nixpkgs.nixlore.dev>
In-Reply-To: <86447@nixpkgs.nixlore.dev>
References: <86447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86447#issuecomment-623541376
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran with ``nixpkgs-review pr 86447`` for ~30 mins, and was still just downloading the upstream dependencies. I think I'll approve this based on approval of #86413, just note for merger that it's not actually tested/built locally.

* [x] reviewed the diff and commit messages
* [x] made sure ofBorg build succeeded for all applicable platforms
* [ ] run nix-review for a reasonable amount of time without any failures (or marked preexisting failures as broken). **Ran for 30 mins, but didn't actually get to build anything in that time.**
