From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go static compilation is broken
Date: Wed, 26 Sep 2018 22:26:43 +0000
Message-ID: <15399.c424889790@nixpkgs.nixlore.dev>
In-Reply-To: <15399@nixpkgs.nixlore.dev>
References: <15399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15399#issuecomment-424889790
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there an example somewhere about using `-ldflags "-s -w -linkmode external -extldflags -static"` inside `buildGoPackage` ? I keep getting errors that looks like `flag provided but not defined: -ldflags` when I try to use the attribute `buildFlags` or `buildFlagsArray`.

Thanks
