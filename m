From: "FranklinYu" <FranklinYu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implicit behavior of nixos-install --no-root-password is unexpected
Date: Fri, 08 May 2020 07:26:08 +0000
Message-ID: <64569.c625679056@nixpkgs.nixlore.dev>
In-Reply-To: <64569@nixpkgs.nixlore.dev>
References: <64569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64569#issuecomment-625679056
X-GitHub-Login: FranklinYu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me `nixos-install --no-root-passwd` generates all the directories. I only need to set password with `passwd --root /mnt root`.
