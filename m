From: "alicerum" <alicerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Refactoring multiple lua modules into luaPackages
Date: Sat, 20 Sep 2014 09:18:54 +0000
Message-ID: <4173.c56262090@nixpkgs.nixlore.dev>
In-Reply-To: <4173@nixpkgs.nixlore.dev>
References: <4173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4173#issuecomment-56262090
X-GitHub-Login: alicerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you all very much! I'll fix everything tomorrow in the evening. It's
my birthday so unfortunately I'm not going to be around my laptop today.

суббота, 20 сентября 2014 г. пользователь Domen Kožar написал:

> Use callPackage instead of importing buildLuaPackage so that one could
> override it (also to not repeat func args)
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/4173#issuecomment-56261354.
