From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installed terminfo does not load correctly when logging in to a zsh user over ssh
Date: Tue, 24 Jan 2017 23:17:07 +0000
Message-ID: <19785.c274970652@nixpkgs.nixlore.dev>
In-Reply-To: <19785@nixpkgs.nixlore.dev>
References: <19785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19785#issuecomment-274970652
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi guys, just wanted to say that I also get this but that the workaround on [the comment above](https://github.com/NixOS/nixpkgs/issues/19785#issuecomment-257421833) works for me.

I'm also using `zsh` with `rxvt_unicode`. My TERM is slightly different `rxvt-unicode-256color` instead of `colors`. @corngood was also able to reproduce the issue while discussing this via IRC.
