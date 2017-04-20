From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epiphany: TLS/SSL support
Date: Thu, 20 Apr 2017 06:36:49 +0000
Message-ID: <17221.c295598446@nixpkgs.nixlore.dev>
In-Reply-To: <17221@nixpkgs.nixlore.dev>
References: <17221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17221#issuecomment-295598446
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is glib_networking a dependencies of both? Usually GIO_EXTRA_MODULES are picked up by wrapGAppsHook.

It is a dependency of epiphany but not included in the wrapper.
