From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: v243 -> v243.3
Date: Sun, 24 Nov 2019 11:16:48 +0000
Message-ID: <74026.c557878931@nixpkgs.nixlore.dev>
In-Reply-To: <74026@nixpkgs.nixlore.dev>
References: <74026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74026#issuecomment-557878931
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would sufficient QA be overriding systemd.package to this rev and
> giving it a spin?

It is sufficient to verify that it isn't utterly broken. I'll switch my
laptops configuration to this revision once my hydra finished building
this PR. (I previously only build it on top of master)
