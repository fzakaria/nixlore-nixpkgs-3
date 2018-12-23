From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.scrapy: fix build on Python 3.7
Date: Sun, 23 Dec 2018 13:32:36 +0000
Message-ID: <52719.c449636688@nixpkgs.nixlore.dev>
In-Reply-To: <52719@nixpkgs.nixlore.dev>
References: <52719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52719#issuecomment-449636688
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built and tested locally. The Python2 build occurs because of a broken dependency (see also https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python27Packages.scrapy.x86_64-linux).

Just to be sure, let's build this with ofBorg as well.

@GrahamcOfBorg test python37Packages.scrapy
