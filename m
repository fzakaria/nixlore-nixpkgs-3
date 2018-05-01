From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve cross referencing in NixOS Manual
Date: Tue, 01 May 2018 01:30:02 +0000
Message-ID: <38831.c385576857@nixpkgs.nixlore.dev>
In-Reply-To: <38831@nixpkgs.nixlore.dev>
References: <38831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38831#issuecomment-385576857
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what dependencies do we consider acceptable for building the manual? Haskell is a good fit for this kind of problem and already has libraries for parsing Nix, but I don't know how maintainable the community would find it

Haskell is much too big. NixOS docs's build closure should remain fairly small.
