From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgrade virtualbox: 4.2.18 -> 4.2.22
Date: Wed, 19 Feb 2014 16:03:57 +0000
Message-ID: <1780.c35514440@nixpkgs.nixlore.dev>
In-Reply-To: <1780@nixpkgs.nixlore.dev>
References: <1780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1780#issuecomment-35514440
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I haven't encountered anyway. My setup is an Ubuntu 13.10 host with VirtualBox 4.2.22 which is what NixOps uses (from virtualbox.org, not the Ubuntu repos of course) using `nixops-1.2` (latest) and the latest Nix. With these changes I've successfully deployed grsec and vanilla kernels into Virtualbox with the guest additions with little trouble.
