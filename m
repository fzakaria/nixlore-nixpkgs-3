From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dns-root-data: 2017-08-29 -> 2017-10-24
Date: Mon, 20 Nov 2017 09:39:03 +0000
Message-ID: <31331.c345641450@nixpkgs.nixlore.dev>
In-Reply-To: <31331@nixpkgs.nixlore.dev>
References: <31331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31331#issuecomment-345641450
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Binaries for different prefix are different, because the absolute paths are often hardcoded in the executables and elsewhere.  You can circumvent this, e.g. see https://nixos.wiki/wiki/Nix_Installation_Guide#Installing_without_root_permissions
