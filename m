From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: 1.21.0 -> 1.22.1
Date: Sat, 25 Nov 2017 22:46:38 +0000
Message-ID: <31982.c346971240@nixpkgs.nixlore.dev>
In-Reply-To: <31982@nixpkgs.nixlore.dev>
References: <31982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31982#issuecomment-346971240
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> re-enabled bokeh but it's still failing for me on NixOS with sandbox enabled (EDIT: actually it's also failing on master for me). There is no maintainer for the package so either become a maintainer or I will mark it as broken.

You should not mark the package as broken when you do not know why it is breaking and it works for everyone but you. I have already posted the [link](https://hydra.nixos.org/jobset/nixpkgs/trunk/jobs-tab?filter=bokeh) that proves that Hydra can build it on master. Now I have [added](https://github.com/NixOS/nixpkgs/commit/c97ea968609d30e897dff4fd0d199468132526c0) myself to its maintainers. Please open a separate issue and attach the complete build log.
