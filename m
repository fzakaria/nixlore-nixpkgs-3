From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix: GlusterFS python tools all have import errors
Date: Thu, 11 May 2017 17:30:36 +0000
Message-ID: <25709.c300860662@nixpkgs.nixlore.dev>
In-Reply-To: <25709@nixpkgs.nixlore.dev>
References: <25709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25709#issuecomment-300860662
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Re: checking on upgrade: maybe run --help on everything in $out/bin so that a new problem will not go unnoticed?

@7c6f434c I can't do that, because not all programs accept `--help` (see for example `gluster` being commented out).
