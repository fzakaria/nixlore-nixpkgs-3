From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make cross-compiling with the crossSystem argument work
Date: Sun, 02 Oct 2016 05:28:03 +0000
Message-ID: <18386.c250954647@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386#issuecomment-250954647
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My Raspberry Pi bootstrap tools (compiled from https://github.com/DavidEGrayson/nixpkgs/commit/9cedf1b7a794e70706804b7239807f39c0a76ecb ) are compiling for "armv5t" instead of "arm" for some reason, even though the compiler is named armv6l-unknown-linux-gnueabi-gcc.  Debugging the cross GCC is harder than it needs to be because of this issue which I just reported: https://github.com/NixOS/nixpkgs/issues/19151

I will keep debugging it though; I am not stuck.  I suppose my next step would be to see if this is just a GCC issue or also a binutils issue.
