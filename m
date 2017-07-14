From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go does not build
Date: Fri, 14 Jul 2017 05:54:06 +0000
Message-ID: <27357.c315276840@nixpkgs.nixlore.dev>
In-Reply-To: <27357@nixpkgs.nixlore.dev>
References: <27357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27357#issuecomment-315276840
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Debian bug claims in several messages that compilation with gcc-5.4.0 isn't affected, and that's exactly the version we use currently.  Still, I noticed lately that on Hydra + i686 that the go tests tend to need several attempts to succeed, so that's consistent with the kernel version triggering this &ndash; perhaps some newer similar change in kernels.
