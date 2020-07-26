From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/unifi controller: mongod crashes immediately (Raspberry Pi; aarch64)
Date: Sun, 26 Jul 2020 03:17:56 +0000
Message-ID: <75133.c663930388@nixpkgs.nixlore.dev>
In-Reply-To: <75133@nixpkgs.nixlore.dev>
References: <75133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75133#issuecomment-663930388
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens Did you tried booting with this configuration? I have just tried updating the unstable channel on my rpi and it won't even boot. It freezes on "Starting kernel ...". Rolling back to the previous configuration makes it boot as usual.
