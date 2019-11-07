From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xzoom: fix version
Date: Thu, 07 Nov 2019 14:38:03 +0000
Message-ID: <72178.c551106497@nixpkgs.nixlore.dev>
In-Reply-To: <72178@nixpkgs.nixlore.dev>
References: <72178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72178#issuecomment-551106497
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Not sure why it's like that in debian, I think they'd do something like 0.3-debian_revision
>Perhaps repology stripped that info.

you are right!

https://packages.debian.org/unstable/source/xzoom

xzoom (0.3-25)

I'm not sure if we need to show if our packages have patches or not. Patches should in best case fix issues and provide the behavior upstream intended. If something is broken with out package, users will create an issue here. We will not add new features with patches! But sometimes fix security issues where upstream has not released a new version yet.

We have to discuss it somewhere. What would be a good place? nixpkgs issue, nix issue, discourse, RFC?
