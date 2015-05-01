From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: Fix EFI-only installation
Date: Fri, 01 May 2015 18:34:25 +0000
Message-ID: <7643.c98201299@nixpkgs.nixlore.dev>
In-Reply-To: <7643@nixpkgs.nixlore.dev>
References: <7643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7643#issuecomment-98201299
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like this breaks some assumption about devices in install-grub.pl so I'll have to review this more. Alternatively you could specify nodev as the device and it should work fine.
