From: "alecmev" <alecmev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unfree software is unintuitively hidden for new users
Date: Thu, 09 Mar 2017 01:04:51 +0000
Message-ID: <17126.c285221699@nixpkgs.nixlore.dev>
In-Reply-To: <17126@nixpkgs.nixlore.dev>
References: <17126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17126#issuecomment-285221699
X-GitHub-Login: alecmev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just spent 30~60 minutes trying to figure out why I can't find `google-chrome` via `nix-env -qa`, even though it's clearly in the repo, until I've been pointed to this issue by kind people in #nixos. Maybe add a quick note about `allowUnfree` somewhere high up in the manual, at least in Chapter 2 and Chapter 8, until a warning is implemented? ~Also, I don't see `allowUnfree` documented anywhere, it juts shows up in random issue descriptions and config excerpts~ (e.g. [this wasn't obvious](https://github.com/NixOS/nixpkgs/issues/4766#issuecomment-61373596), spent extra 15 minutes on that).
