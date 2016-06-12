From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome online accounts segfaults when adding my google account
Date: Sun, 12 Jun 2016 15:30:52 +0000
Message-ID: <15531.c225443599@nixpkgs.nixlore.dev>
In-Reply-To: <15531@nixpkgs.nixlore.dev>
References: <15531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15531#issuecomment-225443599
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so what exactly do i actually have to do to a)fix it and b) get it back-ported?

as a experiment im trying to run with
```
  nixpkgs.config.packageOverrides = pkgs : {
    gnome3 = (import <nixosunstable> {}).pkgs.gnome3 ;
  };
```
