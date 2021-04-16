From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: always pass --build, --host to configure
Date: Fri, 16 Apr 2021 21:40:38 +0000
Message-ID: <87909.c821578020@nixpkgs.nixlore.dev>
In-Reply-To: <87909@nixpkgs.nixlore.dev>
References: <87909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87909#issuecomment-821578020
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In other news, https://github.com/NixOS/nixpkgs/pull/119625 is working well and merged. That makes me feel like we should finally do this.

I big question is whether passing the same `--build` and `--host` makes autoconf think cross or native. If native, if falls short of #21471 but is especially harmless.
