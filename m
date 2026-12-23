From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipfs-cluster: use Go 1.26 and start initialization with multi-user.target
Date: Wed, 23 Dec 2026 19:01:31 +0000
Message-ID: <606178.c8005093139@nixpkgs.nixlore.dev>
In-Reply-To: <606178@nixpkgs.nixlore.dev>
References: <606178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606178#issuecomment-8005093139
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223190131.4qtTbxxsPUL9b8-_flsphex_mBZhwTyPxfYDg6H-a5I@z>

Please follow the PR template. Additional checkboxes can of course still be added.

I'm not comfortable with these changes. You also did not explain why the two patches are needed in addition to updating `swiss`. Can we just use Go 1.26 instead? When upstream creates a new release, which is compatible with Go 1.27, we can update to that. I filed an issue upstream: https://github.com/ipfs-cluster/ipfs-cluster/issues/2330
