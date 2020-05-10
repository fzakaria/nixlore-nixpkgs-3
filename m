From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sdrangel broken
Date: Sun, 10 May 2020 20:58:10 +0000
Message-ID: <87511.c626388680@nixpkgs.nixlore.dev>
In-Reply-To: <87511@nixpkgs.nixlore.dev>
References: <87511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87511#issuecomment-626388680
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that [`FindCPUflags.cmake`](https://github.com/f4exb/sdrangel/blob/93c13e449c8b65f3139b26a1bb505513c5773d9e/cmake/Modules/FindCPUflags.cmake) autodetects instruction set.
