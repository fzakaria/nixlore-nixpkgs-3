From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] memtest86-efi: init at 8.0
Date: Sun, 05 May 2019 09:40:57 +0000
Message-ID: <60967.r233770979@nixpkgs.nixlore.dev>
In-Reply-To: <60967@nixpkgs.nixlore.dev>
References: <60967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60967#pullrequestreview-233770979
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> MemTest86 V8 images support only UEFI boot. On machines that don't support UEFI, MemTest86 will not boot. Please download the older V4 BIOS release of MemTest86 instead.

This should be its own derivation (`memtest86-efi` for example) and we should keep the current `memtest86` as-is for non-UEFI systems.
