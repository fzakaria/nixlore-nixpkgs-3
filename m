From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mounting /nix/store and updating grub results into unbootable system
Date: Sat, 17 Dec 2016 02:06:00 +0000
Message-ID: <14999.c267736181@nixpkgs.nixlore.dev>
In-Reply-To: <14999@nixpkgs.nixlore.dev>
References: <14999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14999#issuecomment-267736181
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system the kernel images were actually missing (the symlinks under /nix/store/<path-to-nixos-system>/kernel were broken links). Inserting /nix/store/<whatever> likely would not fix things then, right?

There's a chance that was caused by the same issue, I don't recall if I looked at their full paths. But when I tried to do tab completion from my recovery media (based on the hashes in my /boot/grub/grub.cfg file) it didn't spell out the kernel images. I'm not sure if my system was really screwed up or I just didn't type enough characters for the completion. :-\
