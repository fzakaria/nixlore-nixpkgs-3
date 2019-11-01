From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] iwd: 0.22 -> 1.0
Date: Fri, 01 Nov 2019 11:28:04 +0000
Message-ID: <72321.c548756066@nixpkgs.nixlore.dev>
In-Reply-To: <72321@nixpkgs.nixlore.dev>
References: <72321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72321#issuecomment-548756066
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh and if we currently do much for generating config, they changed the keys to be camelcase and often rewording. It's not suitable for nixpkgs master yet, but my iwd module has a bit more beef in this area, and demonstrates what I mean:
> 
> [dtzWill@57b8f5e#diff-90906f69858d618dcfe8c39518f69a6e](https://github.com/dtzWill/nixpkgs/commit/57b8f5e7a52e8bd7362773a4ad75cb42f3e3b997#diff-90906f69858d618dcfe8c39518f69a6e)

Oooh, we should try to get some of that in nixpkgs. I believe people have been having issues because there's no config installed for iwd, and dhcp woes/resolvconf.
