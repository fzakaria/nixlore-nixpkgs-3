From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium + enablePepperFlash is now giving me chromium-binary-plugins-flashVersion.2.999.999
Date: Sun, 31 Jan 2016 09:06:17 +0000
Message-ID: <12710.c177445252@nixpkgs.nixlore.dev>
In-Reply-To: <12710@nixpkgs.nixlore.dev>
References: <12710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12710#issuecomment-177445252
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed. Fixed for now by reverting that change on both master and 15.09, but in the long term we rather need a bug-free version of that change.
