From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plymouth not useable as a systempkg
Date: Fri, 17 Apr 2015 09:07:19 +0000
Message-ID: <7400.c93948624@nixpkgs.nixlore.dev>
In-Reply-To: <7400@nixpkgs.nixlore.dev>
References: <7400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7400#issuecomment-93948624
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@konobi FWIW, I played around with boot.initrd.postDeviceCommands and postMountCommands. I think the current version of plymouth is out of date, so I would first try to update that and get the test examples working from a booted system. I have stumbled across code in nixpkgs which mentions plymouth (possibly disabling support for it, since we don't have it working yet), so that would also be worth a look.
