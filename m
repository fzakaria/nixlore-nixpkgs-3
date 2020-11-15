From: "saltmade" <saltmade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RaspberryPi 3 aarch64 image doesn't boot
Date: Sun, 15 Nov 2020 17:08:21 +0000
Message-ID: <70320.c727602989@nixpkgs.nixlore.dev>
In-Reply-To: <70320@nixpkgs.nixlore.dev>
References: <70320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70320#issuecomment-727602989
X-GitHub-Login: saltmade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Vourhey Did you change the location of `console=ttyS1,115200n8`? I'm having the same problem with the latest release (nixos-sd-image-20.03.3244.3b28e23a04c-aarch64-linux.img). I see it's already in your output above, at the end of "append" so I'm curious what changed.
