From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update path in udev rule of mdadm
Date: Fri, 30 Jan 2015 19:19:33 +0000
Message-ID: <6006.c72254687@nixpkgs.nixlore.dev>
In-Reply-To: <6006@nixpkgs.nixlore.dev>
References: <6006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6006#issuecomment-72254687
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig, thanks for pointing that out! So what do you suggest?
Without the patch nixos-rebuild fails, at least for me, because it somehow checks whether all udev rules can at least find the referenced binaries. With it, the system may not boot anymore...
