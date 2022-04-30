From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard module issue / upgrade 18.09 -> 19.03
Date: Sat, 30 Apr 2022 16:56:44 +0000
Message-ID: <56040.c1114019372@nixpkgs.nixlore.dev>
In-Reply-To: <56040@nixpkgs.nixlore.dev>
References: <56040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56040#issuecomment-1114019372
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is looking at `/run/booted-system` instead of `/run/current-system`, where the modules are located.

i made it look in `/run/booted-system`first in https://github.com/NixOS/nixpkgs/pull/149244 (end of 2021) (see the attached issue in the pr)


if something is not found in `/run/booted-system` then it should look in `/run/current-system` so maybe thats not working
