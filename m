From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xorgserver: fix build by adding mesa_noglu for dri package
Date: Sun, 13 May 2018 15:42:49 +0000
Message-ID: <40438.c388636059@nixpkgs.nixlore.dev>
In-Reply-To: <40438@nixpkgs.nixlore.dev>
References: <40438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40438#issuecomment-388636059
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This comes from my attempto get xquartz to build. The prpnlem is mesa_noglu is Linux only & we don’t have a compat library for it like libGL that works on macOS
