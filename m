From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blitz: New package, version 0.10
Date: Fri, 21 Nov 2014 10:31:35 +0000
Message-ID: <5062.c63952761@nixpkgs.nixlore.dev>
In-Reply-To: <5062@nixpkgs.nixlore.dev>
References: <5062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5062#issuecomment-63952761
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat 

> So what about adding meaningful meta.platforms to make Hydra build it and put yourself in meta.maintainers? (That is, be notified when it starts to fail.)

Sure, I set linux and darwin, as those are explicitly mentioned in the documentation. I also added myself as a maintainer.

@lethalman (about the travis failure)

> Did you enable chroot builds? If not, that may be the reason.

Yes, I have nixos in a virtualbox machine which has chroot builds enabled. It builds the package successfully.
