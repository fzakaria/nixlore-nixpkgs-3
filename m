From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [r19.09]: python27Packages.cherrypy: fix build
Date: Fri, 22 Nov 2019 14:42:50 +0000
Message-ID: <73920.c557557243@nixpkgs.nixlore.dev>
In-Reply-To: <73920@nixpkgs.nixlore.dev>
References: <73920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73920#issuecomment-557557243
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh: I was about to do a PR for master too, but then encountered some issue that prevents building entirely;

https://github.com/NixOS/nixpkgs/pull/73922
```
> nix-build -I nixpkgs=$(pwd) '<nixpkgs>' -A pkgs.pythonPackages.cherrypy

error: black-19.10b0 not supported for interpreter python2.7
(use '--show-trace' to show detailed location information)
```
So I'm looking into that for a minute.
