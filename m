From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 18.09 htop incompatible with NixOS 18.03
Date: Sat, 19 Jan 2019 18:32:13 +0000
Message-ID: <49279.c455804162@nixpkgs.nixlore.dev>
In-Reply-To: <49279@nixpkgs.nixlore.dev>
References: <49279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49279#issuecomment-455804162
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've the same issue. Sadly upgrading all packages installed via nix-env does not fix it.
Edit: I had some old packages in /root/.nix-profile. After updating those everything works again.
