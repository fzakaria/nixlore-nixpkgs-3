From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3 build is broken
Date: Fri, 04 Sep 2015 20:53:30 +0000
Message-ID: <7957.c137849515@nixpkgs.nixlore.dev>
In-Reply-To: <7957@nixpkgs.nixlore.dev>
References: <7957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7957#issuecomment-137849515
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar 
As far as I can tell, it's not completely fixed - the tests have just been disabled until someone fixes it for real - see `doCheck = false` in 
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/window-managers/i3/default.nix

We may want to keep this or some other issue open until the tests are reenabled
