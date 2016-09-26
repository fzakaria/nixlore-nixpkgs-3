From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slow boot after "openssl: 1.0.1t -> 1.0.1u, 1.0.2h -> 1.0.2i, 1.1.0 -> 1.1.0a"
Date: Mon, 26 Sep 2016 10:12:08 +0000
Message-ID: <18939.c249531403@nixpkgs.nixlore.dev>
In-Reply-To: <18939@nixpkgs.nixlore.dev>
References: <18939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18939#issuecomment-249531403
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Can you check the size of the initrd? (`stat -L /nix/var/nix/profiles/system/initrd`)~~

Actually the video doesn't show a difference in initrd sizes.
