From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python27Packages.faulthandler fails to build
Date: Tue, 30 Jan 2018 12:48:16 +0000
Message-ID: <34415.c361583347@nixpkgs.nixlore.dev>
In-Reply-To: <34415@nixpkgs.nixlore.dev>
References: <34415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34415#issuecomment-361583347
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that a patch is available (https://github.com/vstinner/faulthandler/commit/67b661ebdbbf4067bd173af4d61ba815b9d49616 ), it may make sense to apply it (e.g. done for Fedora https://github.com/vstinner/faulthandler/issues/32#issuecomment-330528946) while waiting for a new release.

I am still happy to try and do that.
