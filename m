From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PSA: systemd in initramfs
Date: Tue, 05 Nov 2019 20:29:01 +0000
Message-ID: <72401.c550005860@nixpkgs.nixlore.dev>
In-Reply-To: <72401@nixpkgs.nixlore.dev>
References: <72401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72401#issuecomment-550005860
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, that sounds indeed sufficient. We can check it later.
findiso finds the iso from the initramfs (you give it the path on the grub kernel-line and it finds the iso from that) implementation is here: https://github.com/NixOS/nixpkgs/pull/69214/files#diff-7f6db71d0673ff55ffb22b0d8d86bf78R451
