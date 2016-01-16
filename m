From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Live CD on USB stick doesn't work on Mac
Date: Sat, 16 Jan 2016 14:34:26 +0000
Message-ID: <4828.c172212545@nixpkgs.nixlore.dev>
In-Reply-To: <4828@nixpkgs.nixlore.dev>
References: <4828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4828#issuecomment-172212545
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue was brought up after #4678 was merged. I'd guess it is solved already.
The automated tests at least give an indication whether QEmu can boot from USB and CD on Uefi and legacy bios. All tests pass: http://hydra.nixos.org/eval/1236697?filter=nixos.tests.boot&compare=1236445&full=
