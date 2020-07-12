From: "psifidotos" <psifidotos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: latte-dock: customizations are not preserved after process ends
Date: Sun, 12 Jul 2020 09:18:20 +0000
Message-ID: <38938.c657195795@nixpkgs.nixlore.dev>
In-Reply-To: <38938@nixpkgs.nixlore.dev>
References: <38938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38938#issuecomment-657195795
X-GitHub-Login: psifidotos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the issue is still there in recent versions 0.9.11

check out that your latte layout files are not set to read-only in ~/.config/latte directory
