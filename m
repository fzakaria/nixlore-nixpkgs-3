From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: align pkgname with attrname
Date: Wed, 02 Sep 2015 13:05:41 +0000
Message-ID: <9602.c137068178@nixpkgs.nixlore.dev>
In-Reply-To: <9602@nixpkgs.nixlore.dev>
References: <9602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9602#issuecomment-137068178
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently we're using name-without-version as the upgrade "slot" (using Gentoo terminology). Maybe we should allow to override this in a package, e.g. `slot = "ffmpeg";`, but it's possible there's a better general solution &ndash; I haven't given it too much thought yet.
