From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to setup keyfile LUKS with `nixos-install`
Date: Tue, 24 Mar 2020 08:55:47 +0000
Message-ID: <83266.c603112660@nixpkgs.nixlore.dev>
In-Reply-To: <83266@nixpkgs.nixlore.dev>
References: <83266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83266#issuecomment-603112660
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this is not a bug in nixos-install, but a flaw in my installation script. Also, `boot.initrd.secrets` would be better to use for this purpose
