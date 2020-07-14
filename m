From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PSA: systemd in initramfs
Date: Tue, 14 Jul 2020 12:16:56 +0000
Message-ID: <72401.c658146189@nixpkgs.nixlore.dev>
In-Reply-To: <72401@nixpkgs.nixlore.dev>
References: <72401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72401#issuecomment-658146189
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up to everyone interested in here - the necessary lvm derivation refactoring was merged, and https://github.com/NixOS/nixpkgs/pull/66856 should add the cryptsetup bits. Help welcome in proposing a test for https://github.com/NixOS/nixpkgs/pull/66856#issuecomment-658144128 ;-)
