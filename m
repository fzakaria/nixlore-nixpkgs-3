From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: avr-gcc-libc fails to compile
Date: Sat, 01 Feb 2014 07:21:05 +0000
Message-ID: <1630.c33865625@nixpkgs.nixlore.dev>
In-Reply-To: <1630@nixpkgs.nixlore.dev>
References: <1630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1630#issuecomment-33865625
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be a problem that you have gcc-4.8.\* in stdenv and use gcc-4.6.\* parts?
