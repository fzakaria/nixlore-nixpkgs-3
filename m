From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mumble-1.3.0-git-2015-11-08 doesn't show icons
Date: Mon, 21 Mar 2016 02:22:08 +0000
Message-ID: <14084.c199086844@nixpkgs.nixlore.dev>
In-Reply-To: <14084@nixpkgs.nixlore.dev>
References: <14084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14084#issuecomment-199086844
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ben0x539 
Mumble bundles all of its own icons, the issue is that it fails to load svg icons.  I looked into this at one point and I believe it may be an issue with qt5 qtsvg, but I could be wrong.

cc @ttuegel
