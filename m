From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Live CD: memtest is missing in UEFI mode
Date: Thu, 22 Aug 2024 08:35:47 +0000
Message-ID: <26815.c2304095134@nixpkgs.nixlore.dev>
In-Reply-To: <26815@nixpkgs.nixlore.dev>
References: <26815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26815#issuecomment-2304095134
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-opening since memtest86+ is compatible with UEFI now (from https://memtest.org/):

> Memtest86+ can be loaded and run either directly by a PC BIOS (legacy or UEFI) or via an intermediate bootloader that supports the Linux 16-bit, 32-bit, 64-bit, or EFI handover boot protocol.
