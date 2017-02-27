From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils conflicts with itself (due to .dev output)
Date: Mon, 27 Feb 2017 11:39:11 +0000
Message-ID: <18839.c282697615@nixpkgs.nixlore.dev>
In-Reply-To: <18839@nixpkgs.nixlore.dev>
References: <18839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18839#issuecomment-282697615
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I somehow missed this.  I believe the symlink is useless, especially now that we have `binutils.out` as the default.
