From: "acertain" <acertain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccacheStdenv does not pass libc tests
Date: Sat, 30 May 2015 08:53:51 +0000
Message-ID: <2387.c107012542@nixpkgs.nixlore.dev>
In-Reply-To: <2387@nixpkgs.nixlore.dev>
References: <2387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2387#issuecomment-107012542
X-GitHub-Login: acertain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I suspected, I had to rebuild to get nix to take either `build-use-chroot` or `build-extra-chroot-dirs` (`--option` on nixos-rebuild didn't work, copying and editing /etc/nix/nix.conf didn't work)
