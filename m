From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [fatal urgent buggy] nix openjdk 8 can't run on Linux 2.6.32-431.el6.x86_64
Date: Wed, 25 Jul 2018 08:25:32 +0000
Message-ID: <44070.c407675469@nixpkgs.nixlore.dev>
In-Reply-To: <44070@nixpkgs.nixlore.dev>
References: <44070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44070#issuecomment-407675469
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It _might_ be some imperfection in https://github.com/NixOS/nixpkgs/pull/32954 &ndash; I'm far from really understanding glibc :-)  You may try to LD_PRELOAD the system libc, for example.
