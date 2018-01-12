From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meltdown and Spectre patches for NixOS
Date: Fri, 12 Jan 2018 07:04:35 +0000
Message-ID: <33414.c357159337@nixpkgs.nixlore.dev>
In-Reply-To: <33414@nixpkgs.nixlore.dev>
References: <33414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33414#issuecomment-357159337
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: please ignore this comment; I have an AMD CPU

~~Is KPTI disabled by default? It seems to be on my system (release-17.09):~~

    james angel-nixos ~ $ dmesg|grep isolation
    [    0.000000] Kernel/User page tables isolation: disabled
    james angel-nixos ~ $ uname -r
    4.9.75

~~If this isn't just some quirk of my own setup, should we consider enabling it by default? I had assumed I was safe after just updating, until I decided to double-check.~~
