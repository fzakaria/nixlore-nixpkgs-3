From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rootfs tarball
Date: Sat, 28 Jan 2017 15:28:18 +0000
Message-ID: <19522.c275854474@nixpkgs.nixlore.dev>
In-Reply-To: <19522@nixpkgs.nixlore.dev>
References: <19522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19522#issuecomment-275854474
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this tarball seems to vanish instantly after generation. ☹️ I used the „reproduce this build“ link and compiled it myself, problem is the resulting tarball seems to only contain /nix/store and some mountpoints but no something like /etc/os-release (or any /etc at all) so that I could execute it with e.g. systemd-nspawn.
