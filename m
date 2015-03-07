From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphics state is broken after resume from suspend-to-RAM
Date: Sat, 07 Mar 2015 09:05:40 +0000
Message-ID: <6692.c77680489@nixpkgs.nixlore.dev>
In-Reply-To: <6692@nixpkgs.nixlore.dev>
References: <6692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6692#issuecomment-77680489
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@codyopel #6617 isn't related (It's about configuring the resumeDevice for hibernation).

@anderspapitto I don't see any mention of services.xserver.videoDrivers, did you try setting that correctly? I guess it has an intel GPU? Otherwise, have you found reports of this issue on other distros?
