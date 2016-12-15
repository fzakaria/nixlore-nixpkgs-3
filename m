From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate using OverlayFS for nixos containers
Date: Thu, 15 Dec 2016 21:56:54 +0000
Message-ID: <21183.c267456094@nixpkgs.nixlore.dev>
In-Reply-To: <21183@nixpkgs.nixlore.dev>
References: <21183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21183#issuecomment-267456094
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS containers are systemd-nspawn+bind mounts. My impression is that overlayfs is commonly used to run container instances from a (shared) pristine OS runtime (to maximize sharing & having a sane way to do upgrades), but that's not too relevant for us, I think.
