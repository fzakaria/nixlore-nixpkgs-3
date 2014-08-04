From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: revert to sysconfdir=/etc. Closes #3453
Date: Mon, 04 Aug 2014 18:29:14 +0000
Message-ID: <3461.c51098303@nixpkgs.nixlore.dev>
In-Reply-To: <3461@nixpkgs.nixlore.dev>
References: <3461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3461#issuecomment-51098303
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat doesn't seem that hydra caught it before the rebuild. This is the diff of the inputs of the current evaluation:  http://hydra.nixos.org/api/scmdiff?uri=git://github.com/NixOS/nixpkgs.git&rev1=0769fc5b77eb76c6a794187f173c48f912fc837c&rev2=2d326e5032fda2210ff84118a526195f0a68bd24&type=git&branch=
