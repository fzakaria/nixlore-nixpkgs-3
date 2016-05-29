From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-5.3.0-lib contains 32 bit libs in lib64 and breaks buildFHSUserEnv/buildFHSChrootEnv
Date: Sun, 29 May 2016 21:17:21 +0000
Message-ID: <15033.c222383210@nixpkgs.nixlore.dev>
In-Reply-To: <15033@nixpkgs.nixlore.dev>
References: <15033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15033#issuecomment-222383210
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gcc_multi` is supposed to be able to compile _both_ 64-bit and 32-bit stuff.
