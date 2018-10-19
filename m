From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64-linux required to build netboot PXE image on x86_64-linux
Date: Fri, 19 Oct 2018 16:58:54 +0000
Message-ID: <39959.c431429751@nixpkgs.nixlore.dev>
In-Reply-To: <39959@nixpkgs.nixlore.dev>
References: <39959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39959#issuecomment-431429751
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You need to do -A netboot.x86_64-linux, not just plain -A netboot.

Maybe https://nixos.org/nixos/manual/index.html#sec-booting-from-pxe should be corrected.
