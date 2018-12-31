From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: suitesparse build failed on hydra (transiently)
Date: Mon, 31 Dec 2018 15:40:28 +0000
Message-ID: <52709.c450659680@nixpkgs.nixlore.dev>
In-Reply-To: <52709@nixpkgs.nixlore.dev>
References: <52709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52709#issuecomment-450659680
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar looking issue: https://github.com/JuliaLang/julia/issues/20123

I'm currently building suitesparse in a loop, trying to reproduce the issue. There is also a 5.4.0 release that has "GraphBLAS 2.2.2: many upgrades and new features, a few bug fixes" in its changelog. Maybe that'll fix it.
