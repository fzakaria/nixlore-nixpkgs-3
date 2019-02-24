From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.28 -> 6.0.6
Date: Sun, 24 Feb 2019 23:59:31 +0000
Message-ID: <53120.c466831995@nixpkgs.nixlore.dev>
In-Reply-To: <53120@nixpkgs.nixlore.dev>
References: <53120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53120#issuecomment-466831995
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also looked at your nixos configuration. You try to enable extension pack with `virtualbox.enableExtensionPack = true;` . It never worked for me this way, so I enabled it using virtualbox host module:

ok, this is embarrassing. with the system config, everything seems to work now. (the menu-based download for the guest additions fails with repeatably with unspecified network errors, probably not something we should fix)

sorry for not a/b testing and thanks for debugging my configuration @ptrhlm ;-)

as far as I'm concerned, the Extension Pack issue is resolved. cc @jb55
