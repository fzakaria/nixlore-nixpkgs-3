From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.praw does not build on nixos-unstable
Date: Tue, 11 Dec 2018 01:46:47 +0000
Message-ID: <51810.c446041848@nixpkgs.nixlore.dev>
In-Reply-To: <51810@nixpkgs.nixlore.dev>
References: <51810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51810#issuecomment-446041848
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had tried to add to my overlay but for some reason it had no effect.
```
         praw = pythonsuper.praw.overrideAttrs (oldAttrs: {
          doCheck = false;
        });
```
I cherry picked the patch and could rebuild. Thanks for the info. !
