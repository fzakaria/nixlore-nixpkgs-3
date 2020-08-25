From: "Robertof" <Robertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-ext4-fs: always allow execution of resize2fs
Date: Tue, 25 Aug 2020 12:07:03 +0000
Message-ID: <86366.c679984104@nixpkgs.nixlore.dev>
In-Reply-To: <86366@nixpkgs.nixlore.dev>
References: <86366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86366#issuecomment-679984104
X-GitHub-Login: Robertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't needed anymore since #82718 was merged and it solved the issue in another way (by not using `cptofs` anymore). In the event that the image generation logic is changed again I'll reopen this, but I think it makes sense to not keep this unnecessarily open if not needed!

Thanks again @misuzu for the great work with your original patch 💪
