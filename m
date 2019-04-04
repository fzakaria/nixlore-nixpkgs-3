From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vdirsyncer fails to sync
Date: Thu, 04 Apr 2019 18:56:00 +0000
Message-ID: <58563.c480021046@nixpkgs.nixlore.dev>
In-Reply-To: <58563@nixpkgs.nixlore.dev>
References: <58563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58563#issuecomment-480021046
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are [a few bugs that](https://github.com/pimutils/vdirsyncer/issues/740#issuecomment-395047933) [are fixed](https://github.com/pimutils/vdirsyncer/issues/745#issuecomment-396934915) [in master](https://github.com/pimutils/vdirsyncer/issues/761#issuecomment-408588673), so I'd rather not downgrade.  I'd be happy with a `vdirsyncerStable` package for the 0.16 branch though.
