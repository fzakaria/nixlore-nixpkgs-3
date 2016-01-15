From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] letsencrypt: 0.1.0 -> 0.1.1-corrected
Date: Fri, 15 Jan 2016 00:53:11 +0000
Message-ID: <12123.c171832011@nixpkgs.nixlore.dev>
In-Reply-To: <12123@nixpkgs.nixlore.dev>
References: <12123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12123#issuecomment-171832011
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, thanks for the reminder about this PR - I need to get it updated

On Thu, Jan 14, 2016, 7:20 PM Tobias Geerinckx-Rice <
notifications@github.com> wrote:

> @benley https://github.com/benley: this breaks simp_le, which can no
> longer find acme.
>
> Processing ./simp_le-0-py2-none-any.whl
> Collecting acme==0.1.0 (from simp-le==0)
>   Could not find a version that satisfies the requirement acme==0.1.0 (from simp-le==0) (from versions: )
> No matching distribution found for acme==0.1.0 (from simp-le==0)
> builder for â€˜/nix/store/nzs2jl8jzhix60mjks3vr5442xb2q0jh-python2.7-simp_le-20151207.drvâ€™ failed with exit code 1
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/12123#issuecomment-171827262.
