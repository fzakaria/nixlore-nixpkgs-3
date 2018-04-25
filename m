From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vlc: 2.2.8 -> 3.0.2
Date: Wed, 25 Apr 2018 01:40:02 +0000
Message-ID: <35124.c384134041@nixpkgs.nixlore.dev>
In-Reply-To: <35124@nixpkgs.nixlore.dev>
References: <35124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35124#issuecomment-384134041
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @vaibhavsagar, any chance you can incorporate the changes from #39037 as well? That PR is working fine except for the stale plugins spam on the console and it fixes a few other things (drops the npapi plugin, fixes live555, drops qt4)
