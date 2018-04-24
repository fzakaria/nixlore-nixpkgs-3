From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: isArm -> isAarch32
Date: Tue, 24 Apr 2018 20:19:35 +0000
Message-ID: <37401.c384066255@nixpkgs.nixlore.dev>
In-Reply-To: <37401@nixpkgs.nixlore.dev>
References: <37401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37401#issuecomment-384066255
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ambiguity has bit me before; I think it's a problem. Seeing as this does not change any actual triples or rename any actual architectures, and only changes a superficial nix-level binding, I see no tangible drawbacks beyond an occasional user wondering why `isArm` doesn't exist (who will be quickly satisfied to find `is32BitArm`).
