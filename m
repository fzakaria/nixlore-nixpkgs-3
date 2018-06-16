From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: add static output
Date: Sat, 16 Jun 2018 07:33:33 +0000
Message-ID: <41915.c397794286@nixpkgs.nixlore.dev>
In-Reply-To: <41915@nixpkgs.nixlore.dev>
References: <41915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41915#issuecomment-397794286
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej I no longer have such binaries to get more details but I don't think it required a global glibc since I could run the produced static binary in a NixOS test VM (sandboxed).

For my current usecase, I'd prefer to use static libraries because the project I'm compiling is doing this upstream, on Debian and Fedora distros. so I just want to do the same on NixOS.
But thanks for `ldcp`, this could be useful in different contexts:/
