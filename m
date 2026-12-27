From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pcscd: use /etc/reader.conf.d
Date: Sun, 27 Dec 2026 16:22:33 +0000
Message-ID: <607638.c8124898483@nixpkgs.nixlore.dev>
In-Reply-To: <607638@nixpkgs.nixlore.dev>
References: <607638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607638#issuecomment-8124898483
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I moved switching to use `PCSC_ARGS` into https://github.com/NixOS/nixpkgs/pull/608120, and using `/etc/reader.conf.d` in #608014 (already merged).

Regarding `sysconfdir`, let's wait on upstream, ideally we can drop this without shipping a downstream patch. And then also drop `usbdropdir` then if possible.
