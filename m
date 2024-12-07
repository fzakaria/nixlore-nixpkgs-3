From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos: add environment.gnome3.enableExtensions
Date: Sat, 07 Dec 2024 09:16:19 +0000
Message-ID: <46433.c2525045929@nixpkgs.nixlore.dev>
In-Reply-To: <46433@nixpkgs.nixlore.dev>
References: <46433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46433#issuecomment-2525045929
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since we can enable extensions that way (and through [home-manager](https://github.com/NixOS/nixpkgs/pull/46433#issuecomment-2440041987)), is this PR still relevant? @bjornfor @jtojnar

I still think it's valuable to have a simple interface. Why not turn your code above into a NixOS module with `environment.gnom3.enableExtensions = [ ... ]` interface?
