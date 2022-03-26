From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fsck and mount systemd units fail on multidevice bcachefs filesystem
Date: Sat, 26 Mar 2022 05:57:43 +0000
Message-ID: <72970.c1079614682@nixpkgs.nixlore.dev>
In-Reply-To: <72970@nixpkgs.nixlore.dev>
References: <72970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72970#issuecomment-1079614682
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this still relevant?
I don't have any problems anymore on my end, and ``nixos-generate-config`` correctly generates what should be mounted, even multi-device, and it seems like it mounts properly.
AFAIK bcachefs does it's own fsck on mount, but I could be wrong.
