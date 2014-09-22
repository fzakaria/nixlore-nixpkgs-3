From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update/Improve ati_unfree.
Date: Mon, 22 Sep 2014 00:12:23 +0000
Message-ID: <4185.c56317930@nixpkgs.nixlore.dev>
In-Reply-To: <4185@nixpkgs.nixlore.dev>
References: <4185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4185#issuecomment-56317930
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confident that things don't break on 64bit linux. If anyone has issues with a particular card (which is what prompted the patches for me) on this version then we can add more versions of the ati drivers.

I haven't tested on 32bit linux. Up to you whether or not we wait until I (or someone) can test that. Regardless I'll set up a test 32bit nixos install and test when I can.
