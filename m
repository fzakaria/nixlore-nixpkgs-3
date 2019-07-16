From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: 0.8.0 -> 0.8.4
Date: Tue, 16 Jul 2019 10:45:25 +0000
Message-ID: <64292.c511765170@nixpkgs.nixlore.dev>
In-Reply-To: <64292@nixpkgs.nixlore.dev>
References: <64292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64292#issuecomment-511765170
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package regressed on darwin (against master), most likely due to this update:  https://hydra.nixos.org/job/nixpkgs/staging-next/libxkbcommon.x86_64-darwin

_One package wouldn't usually be a problem by itself, but this one has quite some reverse dependencies._
