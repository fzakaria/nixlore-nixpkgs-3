From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] texlive: 2015 -> 2016
Date: Mon, 08 Aug 2016 12:02:16 +0000
Message-ID: <16391.c238215824@nixpkgs.nixlore.dev>
In-Reply-To: <16391@nixpkgs.nixlore.dev>
References: <16391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16391#issuecomment-238215824
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Now that Darwin and Linux have both been tested, it should be as straightforward _s/lesstif/motif/g_.
Besides, I think _"--without-x"_ is probably preventing it from being used anyhow so it's only being evaluate by autoconf.

Edit: Btw, isn't _"--without-x"_ keeping xorg font server from supplying certain fonts?
