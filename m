From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gvfs: 1.42.1 -> 1.42.2
Date: Thu, 28 Nov 2019 06:11:45 +0000
Message-ID: <74423.c559356558@nixpkgs.nixlore.dev>
In-Reply-To: <74423@nixpkgs.nixlore.dev>
References: <74423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74423#issuecomment-559356558
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Major changes in 1.42.2
=======================
* gdbus: Add workaround for deadlocks when cancelling jobs

So should be fine.

The aarch64 failure isn't new: https://hydra.nixos.org/job/nixpkgs/trunk/gnome3.gvfs.aarch64-linux
