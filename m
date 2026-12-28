From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-initrd: drop redundant initrd-switch-root deps
Date: Mon, 28 Dec 2026 00:50:53 +0000
Message-ID: <600011.c8134794389@nixpkgs.nixlore.dev>
In-Reply-To: <600011@nixpkgs.nixlore.dev>
References: <600011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600011#issuecomment-8134794389
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> which are already available through DefaultEnvironment = "PATH=/bin:/sbin"

I don't know what this means, these paths don't mean anything on NixOS.
