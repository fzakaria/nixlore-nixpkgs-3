From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] palemoon: 27.9.4 -> 28.6.0.1, refactor
Date: Sat, 20 Jul 2019 08:40:03 +0000
Message-ID: <64499.c513449173@nixpkgs.nixlore.dev>
In-Reply-To: <64499@nixpkgs.nixlore.dev>
References: <64499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64499#issuecomment-513449173
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also it looks like the tests are failing on aarch64-linux.

I don't think upstream supports non-x86 architectures or macOS, so I can change the platforms.
```nix
platforms = [ "i686-linux" "x86_64-linux" ];
```
