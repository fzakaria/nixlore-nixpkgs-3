From: "pallavagarwal07" <pallavagarwal07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build a mirror of cache.nixos.org or anything else to speed up nixos-install?
Date: Tue, 13 Feb 2018 13:19:56 +0000
Message-ID: <32659.c365264342@nixpkgs.nixlore.dev>
In-Reply-To: <32659@nixpkgs.nixlore.dev>
References: <32659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32659#issuecomment-365264342
X-GitHub-Login: pallavagarwal07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra 
We at IIT Kanpur (institute) also want to set up a local mirror. I tried the `nix copy` command but it seems to download packages sequentially one by one (and thus is extremely slow). Could you advise on what I might be doing wrong?

Note that our mirror would be public, so probably would help other people too :)
