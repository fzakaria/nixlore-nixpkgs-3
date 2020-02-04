From: "brodul" <brodul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox "Kernel driver not accessible"
Date: Tue, 04 Feb 2020 15:59:07 +0000
Message-ID: <76108.c581979141@nixpkgs.nixlore.dev>
In-Reply-To: <76108@nixpkgs.nixlore.dev>
References: <76108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76108#issuecomment-581979141
X-GitHub-Login: brodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I upgraded the channel.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.87, NixOS, 19.09.2008.ea553d8c67c (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-19.09.2008.ea553d8c67c"`
 - channels(brodul): `"nixpkgs-20.03pre202090.93e8c34e2e4"`
 - nixpkgs: `/home/brodul/.nix-defexpr/channels/nixpkgs`

Removed the `virtualbox.host.enable = true` switched then added it back and switched. 
Started working.
@iterprise try updating the channel and rebuild. :rocket:
