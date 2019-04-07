From: "iwinux" <iwinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-remote: use buildPythonApplication
Date: Sun, 07 Apr 2019 08:03:29 +0000
Message-ID: <54717.c480568482@nixpkgs.nixlore.dev>
In-Reply-To: <54717@nixpkgs.nixlore.dev>
References: <54717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54717#issuecomment-480568482
X-GitHub-Login: iwinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to revert it to `buildPythonPackage ` in overlay? I'm using `neovim-remote` in one of my overlays with `python37.withPackages`.
