From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate using OverlayFS for nixos containers
Date: Sat, 17 Dec 2016 20:03:49 +0000
Message-ID: <21183.c267783736@nixpkgs.nixlore.dev>
In-Reply-To: <21183@nixpkgs.nixlore.dev>
References: <21183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21183#issuecomment-267783736
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW OverlayFS is not POSIX-complete: (search for POSIX here:) https://docs.docker.com/engine/userguide/storagedriver/overlayfs-driver/
