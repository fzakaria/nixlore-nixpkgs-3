From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby-zoom: init at 4.1.0
Date: Sun, 23 Oct 2016 14:06:15 +0000
Message-ID: <19799.c255590556@nixpkgs.nixlore.dev>
In-Reply-To: <19799@nixpkgs.nixlore.dev>
References: <19799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19799#issuecomment-255590556
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to add ncurses as a build input:

``` nix
buildInputs = [ ncurses ];
```
