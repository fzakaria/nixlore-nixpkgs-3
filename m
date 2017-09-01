From: "ixxie" <ixxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OSError: [Errno 30] Read-only file system: '/boot/efi/nixos/vgbwi0dnqv79j3k051myc6vbyqkjwns6-linux-4.9.37-bzImage.efi'
Date: Fri, 01 Sep 2017 11:44:20 +0000
Message-ID: <28817.c326559935@nixpkgs.nixlore.dev>
In-Reply-To: <28817@nixpkgs.nixlore.dev>
References: <28817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28817#issuecomment-326559935
X-GitHub-Login: ixxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the likely culprit of the dirty bit is that my rebuild blackscreened my system, and it seems I went for a hard reboot before the rebuild was finished.
