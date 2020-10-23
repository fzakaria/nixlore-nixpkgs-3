From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.{system,localSystem,crossSystem} *values* are useless
Date: Fri, 23 Oct 2020 07:45:23 +0000
Message-ID: <49765.c715095350@nixpkgs.nixlore.dev>
In-Reply-To: <49765@nixpkgs.nixlore.dev>
References: <49765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49765#issuecomment-715095350
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just dropping a thought that was floating around in my brain:
`nixpkgs.targetSystem`, which is currently `nixpkgs.crossSystem.system` should probably be set by `nixos-generate-config` in `hardware-configurationx.nix` since its a static property of the target system.
