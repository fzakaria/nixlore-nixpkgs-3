From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] iso-image: make reproducible by not relying on mcopy's readdir
Date: Mon, 01 Jun 2020 13:11:12 +0000
Message-ID: <58694.c636852456@nixpkgs.nixlore.dev>
In-Reply-To: <58694@nixpkgs.nixlore.dev>
References: <58694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58694#issuecomment-636852456
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I don't have the time to finish this off… well, anyone, feel free to take over, at least the non-reproducibility source is pointed out by the comments in the code of this PR, even though the way I tried to fix it apparently makes `nixosTests.boot.uefiUsb` fail to succeed for some reason :)
