From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Switch stdenvs to pure-darwin
Date: Thu, 15 Oct 2015 12:53:25 +0000
Message-ID: <10187.c148375946@nixpkgs.nixlore.dev>
In-Reply-To: <10187@nixpkgs.nixlore.dev>
References: <10187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10187#issuecomment-148375946
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the failing derivation (`/nix/store/y3n191kgrrvc4r3rafz5hb919id8njs2-mkdir.drv`) has `system` set to `x86_64-linux`, which I assume should be `x86_64-darwin`. Our Mac does not have sandbox builds enabled BTW.
