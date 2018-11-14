From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.dropbox: 9.0.0 -> 9.1.0
Date: Wed, 14 Nov 2018 08:28:11 +0000
Message-ID: <49996.c438578513@nixpkgs.nixlore.dev>
In-Reply-To: <49996@nixpkgs.nixlore.dev>
References: <49996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49996#issuecomment-438578513
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'm pretty surprised to see this and others merged -- mostly because they seem to all break our convention ("rule"?) to use sha256's as posted by upstream for python packages, which is easy to see wasn't done for these-- all these new hashes are shorter in length (Nix-style) instead of the longer ones conventionally used/posted by pypi.

Has there been a change in policy in this regard? If so link to discussion/thread would be appreciated! If not, errr please fix :).
( cc python maintainer @FRidh )
