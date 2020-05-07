From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enhanced support for Gerbil, Gambit
Date: Thu, 07 May 2020 06:32:09 +0000
Message-ID: <86843.c625057804@nixpkgs.nixlore.dev>
In-Reply-To: <86843@nixpkgs.nixlore.dev>
References: <86843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86843#issuecomment-625057804
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for the guidance.

> In principle, the first sounds like «unstable library code» and the second like «stable library code running on unstable Gerbil». Not sure which is a closer description of the situation.
> Is there a plan for stable-Gerbil-using library packages in the foreseeable future?

In the near future, all gerbil library packages will be unstable libraries running on top of unstable gerbil.

In some further future, there might be stable libraries on stable gerbil vs unstable libraries on unstable gerbil, and in a further further future, stable on unstable and unstable on stable. But that's all speculation.
