From: "RocketPuppy" <RocketPuppy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage creates images that can be pushed but not pulled from docker hub
Date: Sun, 08 Oct 2017 20:46:42 +0000
Message-ID: <30230.c335037274@nixpkgs.nixlore.dev>
In-Reply-To: <30230@nixpkgs.nixlore.dev>
References: <30230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30230#issuecomment-335037274
X-GitHub-Login: RocketPuppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I had this open I was looking into it some more and ended up trying a full nixos system upgrade to 17.09 to get newer docker client/daemon versions. That seems to have fixed it, but I don't know why. I'm happy to mark this as closed.
