From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slirp4netns: init at v0.3.0-alpha.2
Date: Mon, 11 Feb 2019 13:58:16 +0000
Message-ID: <55446.c462336306@nixpkgs.nixlore.dev>
In-Reply-To: <55446@nixpkgs.nixlore.dev>
References: <55446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55446#issuecomment-462336306
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm afraid I don't have a solution for this meta-question.  Actually, I already have at least one nix expression for a package lying somewhere that seems to work OK but I ended up not using the package in the end and I haven't "published" the expression anywhere.

##### Advantages (of merging)
- it shouldn't break anything
- they would make it easier for people to try the package and start using it, as not everyone can just write such an expression within a couple minutes

##### Disadvantages (of merging)
- it would probably just rot in nixpkgs
- not much indication in nixpkgs how much a package is maintained

I don't know...  it reminds me of our usage `meta.broken` a little, but that's different: an intermediate state for rotting/unmaintained packages between breakage and removal from nixpkgs.
