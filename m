From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pijul is broken in every version - source repo disappeared
Date: Wed, 10 Feb 2016 21:53:18 +0000
Message-ID: <12924.c182597775@nixpkgs.nixlore.dev>
In-Reply-To: <12924@nixpkgs.nixlore.dev>
References: <12924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12924#issuecomment-182597775
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pijul There is a definition for `pijul 0.1` in nixpkgs right now.

It referenced the `0.1` tag in the darcs repo, which now no longer exists. This means `pijul` is currently broken for anyone who didn't install it before you changed repos.

I'm working on a fix to move to `0.2` but it looks like maybe the output directory structure has changed, so I need to wait for my rebuild to finish before I can send a PR.
