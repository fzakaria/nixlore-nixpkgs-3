From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Iosevka: build from source, custom font sets
Date: Mon, 27 Nov 2017 12:21:14 +0000
Message-ID: <31835.c347166097@nixpkgs.nixlore.dev>
In-Reply-To: <31835@nixpkgs.nixlore.dev>
References: <31835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31835#issuecomment-347166097
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Supporting aarch64 involves an additional challenge: otfcc/premake5.lua has no provisions for this architecture.

This would probably be simple... except that my aarch64 board is currently out of commission. I will re-add the fetch-only expression for platforms without otfcc.
