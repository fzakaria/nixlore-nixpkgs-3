From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul: 0.9.3 -> 1.3.0
Date: Fri, 26 Oct 2018 11:21:35 +0000
Message-ID: <48714.c433375724@nixpkgs.nixlore.dev>
In-Reply-To: <48714@nixpkgs.nixlore.dev>
References: <48714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48714#issuecomment-433375724
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~@c00w~ @vdemeester A couple questions:

* The stuff I did in https://github.com/NixOS/nixpkgs/pull/41243/files, is any of that still necessary?
* Specifically, should we include the `README` I added that describes how to update consul in nixpkgs?
* Did you try whether the consul UI works?
* Can you let me know what from https://github.com/NixOS/nixpkgs/pull/43972 I have to cherry-patch in order to test this with `python-consul`? **Update:** I think it's https://github.com/NixOS/nixpkgs/commit/bd2ce52bba8f77a505d2547558b849e4a94b1cfb and https://github.com/NixOS/nixpkgs/commit/719290d5e20e4685f4e070a63b3cc2f1b09c14f1

Thanks!
