From: "telent" <telent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [nomerge] [WIP] make Xen compatible with EFI booting
Date: Fri, 08 Jan 2016 15:41:23 +0000
Message-ID: <12230.c170034577@nixpkgs.nixlore.dev>
In-Reply-To: <12230@nixpkgs.nixlore.dev>
References: <12230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12230#issuecomment-170034577
X-GitHub-Login: telent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it looks like I have to enhance `gummiboot-builder.py` to include xen-specific config in the same way as `install-grub.pl` does for legacy boots
