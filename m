From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krb5 should support the kernel keyring
Date: Fri, 13 Jul 2018 21:27:49 +0000
Message-ID: <43289.c404958625@nixpkgs.nixlore.dev>
In-Reply-To: <43289@nixpkgs.nixlore.dev>
References: <43289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43289#issuecomment-404958625
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually this should be done for us:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/linux/default.nix#L111

I'm not sure why it's necessary here?
