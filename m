From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muvm: Detect NixOS by checking /run/current-system instead
Date: Tue, 29 Dec 2026 10:58:29 +0000
Message-ID: <608838.c8183206111@nixpkgs.nixlore.dev>
In-Reply-To: <608838@nixpkgs.nixlore.dev>
References: <608838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608838#issuecomment-8183206111
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That makes sense. The reason we did it this way is so that the script only runs on NixOS, in the case someone uses muvm from nixpkgs on another system, but it's fine and TIL about etc overlay 

If you still want the check to be stronger, I think you can look at the distro ID in `/etc/os-release` instead.
