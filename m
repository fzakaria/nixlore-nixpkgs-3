From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Aarch64 (ARM64) support
Date: Thu, 07 Sep 2017 11:09:59 +0000
Message-ID: <22117.c327768706@nixpkgs.nixlore.dev>
In-Reply-To: <22117@nixpkgs.nixlore.dev>
References: <22117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22117#issuecomment-327768706
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, better postpone that after ZHF #28643.  I don't think we need to promise "zero failures" on all platforms, though the errors might be annoying if they are too many inside the same jobset.

EDIT: to be clear, I don't expect to use `aarch64` soon *myself*.  (I only plan some 32-bit ARM.)
