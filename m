From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-build-perl-version-0.9912.drv-0 fails to build on unstable
Date: Wed, 26 Apr 2017 11:50:01 +0000
Message-ID: <25229.c297376287@nixpkgs.nixlore.dev>
In-Reply-To: <25229@nixpkgs.nixlore.dev>
References: <25229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25229#issuecomment-297376287
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected this down to being caused by f78c032 "perl: init 5.24.1 and set as default perl", so CC'ing @plumps & @Mic92.
