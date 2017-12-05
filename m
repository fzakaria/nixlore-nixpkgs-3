From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11 384.90 no longer compiles with linuxPackages_latest 4.14.3 on NixOS 17.09
Date: Tue, 05 Dec 2017 08:28:02 +0000
Message-ID: <32330.c349231448@nixpkgs.nixlore.dev>
In-Reply-To: <32330@nixpkgs.nixlore.dev>
References: <32330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32330#issuecomment-349231448
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picking 2517cea04075fce96268431a03ec43324cb08859 “nvidia-x11-stable: 384.90 -> 387.22” to release-17.09 would fix this.
