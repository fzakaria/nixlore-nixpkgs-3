From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive-core-2013 and texlive-extra-2013 have conflicts
Date: Thu, 09 Jan 2014 10:37:19 +0000
Message-ID: <1477.c31918961@nixpkgs.nixlore.dev>
In-Reply-To: <1477@nixpkgs.nixlore.dev>
References: <1477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1477#issuecomment-31918961
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric: It's stated in the linked comment in all-packages.nix and in https://nixos.org/wiki/TexLive_HOWTO :-) 

Environment blocking: note that in this case the packages actually _do_ block each other naturally. We should rather plug the `texLiveAggregationFun` functionality into environment builders -- it's essentially the same problem as #1455 IIRC.
