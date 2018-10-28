From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rngd: fix exec flags and udev rules
Date: Sun, 28 Oct 2018 21:37:00 +0000
Message-ID: <49350.c433743725@nixpkgs.nixlore.dev>
In-Reply-To: <49350@nixpkgs.nixlore.dev>
References: <49350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49350#issuecomment-433743725
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil no backport needed here `rng-tools` is at version 5 on release-18.09 so the service module should keep the old options to avoid conflicting with `tcsd` when trying to access /dev/tpm0
