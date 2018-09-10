From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxshmfence: 1.2 -> 1.3 fixes memfd_create usage w/musl
Date: Mon, 10 Sep 2018 06:32:17 +0000
Message-ID: <46451.c419803304@nixpkgs.nixlore.dev>
In-Reply-To: <46451@nixpkgs.nixlore.dev>
References: <46451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46451#issuecomment-419803304
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simple explanation: We're already at 1.3: 
https://github.com/NixOS/nixpkgs/blob/868f2561b54979a11f62f7451489f94335855530/pkgs/servers/x11/xorg/overrides.nix#L269

You edited the wrong file :smile: 
https://github.com/NixOS/nixpkgs/blob/868f2561b54979a11f62f7451489f94335855530/pkgs/servers/x11/xorg/default.nix#L1
