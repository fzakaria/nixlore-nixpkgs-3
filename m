From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [wip] nixos/lsb.nix: init
Date: Sun, 02 Feb 2020 20:45:19 +0000
Message-ID: <78798.c581175367@nixpkgs.nixlore.dev>
In-Reply-To: <78798@nixpkgs.nixlore.dev>
References: <78798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78798#issuecomment-581175367
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I disagree. There is point in running NixOS even when lsb.enable option exists. We only have to enforce that PR contributor and PR reviewer both have lsb.enable = false && nix.sandbox = true;.
>
> This option is perfectly fine for end-users as long as contributors have pure systems.

If you don’t want a pure system, there are plenty of other distributions that will serve your needs much better than NixOS.

Your suggestion means that in order for somebody to contribute to NixOS, they have to break installations of software that otherwise work for them. That’s going to be great for attracting new contributors! Part of the reason NixOS is so successful is that it’s so easy to go from being an end-user to a contributor.

Plus, if contributors _aren’t allowed_ to use an option, who’s going to maintain it?
