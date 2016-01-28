From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDL2 pkg-config requires x11.
Date: Thu, 28 Jan 2016 06:58:25 +0000
Message-ID: <12585.c176020450@nixpkgs.nixlore.dev>
In-Reply-To: <12585@nixpkgs.nixlore.dev>
References: <12585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12585#issuecomment-176020450
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant that when you have both `SDL2` and `libX11` in `buildInputs`, then all headers will be found by gcc, regardless of what is in *.pc files.
