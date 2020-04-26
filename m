From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-anything: fix building with linux kernel 5.6
Date: Sun, 26 Apr 2020 10:49:04 +0000
Message-ID: <85883.c619528113@nixpkgs.nixlore.dev>
In-Reply-To: <85883@nixpkgs.nixlore.dev>
References: <85883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85883#issuecomment-619528113
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @romildo I'm betting stable will be broken?

It compiles with the default kernel, but fails with `boot.kernelPackages = pkgs.linuxPackages_latest`.
