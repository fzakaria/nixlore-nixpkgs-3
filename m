From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/desktop-managers/xterm: Disable by default
Date: Sun, 01 Sep 2019 21:19:03 +0000
Message-ID: <67355.c526953675@nixpkgs.nixlore.dev>
In-Reply-To: <67355@nixpkgs.nixlore.dev>
References: <67355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67355#issuecomment-526953675
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was actually interested why xterm becomes the default desktopManager in certain instances and not others. That sounds like a bug.

Is it really a bug? Our DEs do not have an inherent ordering so wouldn't it be up to each individual display manager to choose which one to pick by default?
