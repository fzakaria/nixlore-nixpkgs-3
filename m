From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-7.8.3 fails to build on OSX Yosemite
Date: Wed, 03 Dec 2014 11:47:52 +0000
Message-ID: <5122.c65395877@nixpkgs.nixlore.dev>
In-Reply-To: <5122@nixpkgs.nixlore.dev>
References: <5122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5122#issuecomment-65395877
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build environment is changed for all darwin (we don't differentiate darwin versions). It's just that 10.10 upgrade made the impurities show so badly that it finally forced the users to improve it.
