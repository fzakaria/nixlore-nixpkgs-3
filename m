From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2Packages.webtest fails to build
Date: Sun, 27 Oct 2019 13:13:56 +0000
Message-ID: <71824.c546693503@nixpkgs.nixlore.dev>
In-Reply-To: <71824@nixpkgs.nixlore.dev>
References: <71824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71824#issuecomment-546693503
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFter commit 4ba99e2361a193115453ea9a539bc2c9c9479aaf error build package virtinst
`nix build -f ./default.nix virtinst`
```
error: webtest-2.0.32 not supported for interpreter python2.7
(use '--show-trace' to show detailed location information)
```
