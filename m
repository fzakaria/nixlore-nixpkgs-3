From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make QSettings use /run/current-system/sw/etc/xdg instead of /etc/xdg for global settings
Date: Wed, 29 Oct 2014 06:38:21 +0000
Message-ID: <4526.c60880280@nixpkgs.nixlore.dev>
In-Reply-To: <4526@nixpkgs.nixlore.dev>
References: <4526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4526#issuecomment-60880280
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, we can symlink `/etc/xdg` to `${system}/sw/etc/xdg` on NixOS.
