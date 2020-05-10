From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (staging) systemd fails to cross compile to arm
Date: Sun, 10 May 2020 18:23:25 +0000
Message-ID: <86644.c626368504@nixpkgs.nixlore.dev>
In-Reply-To: <86644@nixpkgs.nixlore.dev>
References: <86644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86644#issuecomment-626368504
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, the only problem is the EFI (systemd-boot) part, it does cross-compile and works correctly it without it. 

Trouble (for me :)) is expressing your suggestion using `pkgs.buildPackages` or similar. Will take a look at hacking the linker option but my suspicion is that it's not using the correct linker. :cat: is interefering with my github buttons.
