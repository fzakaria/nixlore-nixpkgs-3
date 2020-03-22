From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: riscv64-none-elf-ld fails with "unrecognised emulation mode: acosx_version_min" on macOS
Date: Sun, 22 Mar 2020 18:41:31 +0000
Message-ID: <83141.c602253283@nixpkgs.nixlore.dev>
In-Reply-To: <83141@nixpkgs.nixlore.dev>
References: <83141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83141#issuecomment-602253283
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by https://github.com/NixOS/nixpkgs/pull/77632. Related to https://github.com/NixOS/nixpkgs/issues/80754
