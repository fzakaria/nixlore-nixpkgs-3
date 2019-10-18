From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome: Make sure it compiles with luajit
Date: Fri, 18 Oct 2019 07:39:23 +0000
Message-ID: <71292.c543572049@nixpkgs.nixlore.dev>
In-Reply-To: <71292@nixpkgs.nixlore.dev>
References: <71292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71292#issuecomment-543572049
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know about the module ? lua modules in nixos/modules/services/x11/window-managers/awesome.nix via `luaModules`.  The wrapper approach may be more straightforward for certain aspects than the module one so it could still be an interesting thing to do.

I have no strong opinon there, I dont use awesome.
