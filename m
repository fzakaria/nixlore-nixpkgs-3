From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enabling texture floats in Mesa
Date: Mon, 20 Mar 2017 20:19:08 +0000
Message-ID: <24116.c287884823@nixpkgs.nixlore.dev>
In-Reply-To: <24116@nixpkgs.nixlore.dev>
References: <24116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24116#issuecomment-287884823
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Better use `mesa_drivers.override` instead of `mesa_noglu.override`~, as there could be other differences, e.g. `grsecEnabled` ATM.  `mesa_drivers` is meant just as a build-time dependency for packages that need it.
