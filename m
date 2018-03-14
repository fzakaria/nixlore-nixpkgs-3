From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamspeak_client is broken in master
Date: Wed, 14 Mar 2018 18:38:22 +0000
Message-ID: <36793.c373131171@nixpkgs.nixlore.dev>
In-Reply-To: <36793@nixpkgs.nixlore.dev>
References: <36793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36793#issuecomment-373131171
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have that in my overlay:
```
  nixpkgs.overlays = [ (self: super: {
    timspik = super.libsForQt510.callPackage ./pkgs/ts.nix {};
  }) ];
```
I've tried with 56, 59, 510, … to no avail.
