From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorgserver / modesetting DDX built without Glamor support
Date: Thu, 28 Jul 2016 18:22:23 +0000
Message-ID: <17327.c235981440@nixpkgs.nixlore.dev>
In-Reply-To: <17327@nixpkgs.nixlore.dev>
References: <17327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17327#issuecomment-235981440
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shados: no changes to the perl script or that generated file should be needed; the server is heavily overridden in `overrides.nix` already.
