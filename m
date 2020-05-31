From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: add option to use qboot
Date: Sun, 31 May 2020 14:56:28 +0000
Message-ID: <88574.c636482271@nixpkgs.nixlore.dev>
In-Reply-To: <88574@nixpkgs.nixlore.dev>
References: <88574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88574#issuecomment-636482271
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More a question, less a requirement for this PR to be merged:

I ran `$(nix-build nixos/tests/qboot.nix -A driver --no-out-link)/bin/nixos-run-vms`, and didn't get any output until the getty prompt. I'd expect the console output to be helpful for debugging and as getty is able to drive the display, can earlier stages too?
