From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {linux,kmod}: patches for buidling with `CONFIG_MODULES` disabled
Date: Wed, 23 Dec 2026 13:34:07 +0000
Message-ID: <587564.c7994552375@nixpkgs.nixlore.dev>
In-Reply-To: <587564@nixpkgs.nixlore.dev>
References: <587564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587564#issuecomment-7994552375
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you encounter an issue without the change regarding the modules output? I've been using a NixOS configuration with CONFIG_MODULES=n and pkgs.linuxManualConfig

I can at least say that this _is_ a problem with modules disabled for the `buildLinux` function.
