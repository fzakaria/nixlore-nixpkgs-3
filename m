From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.virtualboxGuestAdditions: fix hash
Date: Sun, 09 Dec 2018 19:51:58 +0000
Message-ID: <51793.c445565949@nixpkgs.nixlore.dev>
In-Reply-To: <51793@nixpkgs.nixlore.dev>
References: <51793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51793#issuecomment-445565949
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's an [update.py](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/virtualbox/update.py), though it seems to only spit out a json file with the correct hashes.
