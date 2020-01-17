From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] FIDO2 luks support
Date: Fri, 17 Jan 2020 08:22:38 +0000
Message-ID: <77826.c575525254@nixpkgs.nixlore.dev>
In-Reply-To: <77826@nixpkgs.nixlore.dev>
References: <77826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77826#issuecomment-575525254
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @1000101 To test it, follow the documentation to create your credentials and configure your system then run `nixos-rebuild switch -I nixpkgs=https://github.com/mmahut/nixpkgs/archive/fido2luks.tar.gz`.

It works great with latest 5.4.x (5.4.11) kernel but when trying with stable 4.19.x (4.19.95) the prompt gets stuck waiting for additional entropy from the user (even with passwordless setup).
