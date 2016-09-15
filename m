From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghdl: add support for llvm backend
Date: Thu, 15 Sep 2016 14:25:43 +0000
Message-ID: <18566.c247343574@nixpkgs.nixlore.dev>
In-Reply-To: <18566@nixpkgs.nixlore.dev>
References: <18566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18566#issuecomment-247343574
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried with `stdenv_32bit`, but it is not that simple, the build environment to ghdl still looks like 64 bit. I would leave the package as is for now, since ghdl also explicitely states that mcode is not supported on 64 bit systems.
