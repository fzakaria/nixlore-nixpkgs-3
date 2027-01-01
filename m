From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/buildFHSEnv: /etc/localtime symlink to /.host-etc/localtime hides the zone name, so Java falls back to GMT
Date: Fri, 01 Jan 2027 05:22:40 +0000
Message-ID: <610050.c8273866852@nixpkgs.nixlore.dev>
In-Reply-To: <610050@nixpkgs.nixlore.dev>
References: <610050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610050#issuecomment-8273866852
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the context of the full sentence, it's clear to me that "may not be" means "is not allowed to be".

And yeah, the previous paragraph uses "should", but we're not in precise IEEE RFC language here. It's clear on a full readthrough that `/etc/localtime` is only allowed to be a symlink pointing to `/etc/zoneinfo/...` or `zoneinfo/...`. No other option is presented as acceptable.
