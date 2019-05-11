From: "BenBals" <BenBals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.15.2 -> 1.16.0
Date: Sat, 11 May 2019 09:59:09 +0000
Message-ID: <61274.c491497414@nixpkgs.nixlore.dev>
In-Reply-To: <61274@nixpkgs.nixlore.dev>
References: <61274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61274#issuecomment-491497414
X-GitHub-Login: BenBals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package build on Linux nixos-beb 4.19.37 #1-NixOS SMP Sat Apr 27 07:36:41 UTC 2019 x86_64 GNU/Linux
- [x] executables tested on Linux nixos-beb 4.19.37 #1-NixOS SMP Sat Apr 27 07:36:41 UTC 2019 x86_64 GNU/Linux

##### Possible improvements

##### Comments
All test projects I have handy build fine with this. I ran this with nix-review, none of the depending packages fail to build. (The only package depending on the executable I could find is riot-desktop btw.)
