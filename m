From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdrtools: 3.02a06 -> 3.02a09
Date: Mon, 21 Oct 2019 08:13:41 +0000
Message-ID: <71405.c544401481@nixpkgs.nixlore.dev>
In-Reply-To: <71405@nixpkgs.nixlore.dev>
References: <71405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71405#issuecomment-544401481
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a second nixos VM on another machine :

```console
$ nix-review pr 71405 --eval local
[...]
13 package were build:
bashburn bombono brasero cdrtools dvd-slideshow dvdplusrwtools dvdstyler k3b sound-juicer terraform-full terraform-provider-libvirt terraform_0_11-full terragrunt

$ ./results/cdrtools/bin/cdrecord --version
Cdrecord-ProDVD-ProBD-Clone 3.02a09 (x86_64-unknown-linux-gnu) Copyright (C) 1995-2016 Joerg Schilling
```
