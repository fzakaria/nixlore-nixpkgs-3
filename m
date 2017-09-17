From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LUKS single-password unlock
Date: Sun, 17 Sep 2017 22:51:38 +0000
Message-ID: <24386.c330099691@nixpkgs.nixlore.dev>
In-Reply-To: <24386@nixpkgs.nixlore.dev>
References: <24386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24386#issuecomment-330099691
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai it automatically creates unit files from the entries it sees in `/etc/crypttab`: https://www.freedesktop.org/software/systemd/man/systemd-cryptsetup-generator.html
