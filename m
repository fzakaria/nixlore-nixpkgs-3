From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adding vpnc configuration module
Date: Sun, 31 Aug 2014 20:08:09 +0000
Message-ID: <3904.c53999708@nixpkgs.nixlore.dev>
In-Reply-To: <3904@nixpkgs.nixlore.dev>
References: <3904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3904#issuecomment-53999708
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sfultong, we've received the following bug report via @iElectric from the #nixos IRC channel:

> Hi, I have error while building latest nixpkgs: "error: The option value networking.vpnc.services' in/nix/store/s7yz7dmlk9vf95ifb7iv9pa0bkdndp8b-nixos-config/expressions/nixpkgs/nixos/modules/config/vpnc.nix' is not a attribute set of strings."

Have you tested what this patch does on a system that doesn't define the `networking.vpnc.services` option?
