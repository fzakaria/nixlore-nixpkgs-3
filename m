From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Staging merge
Date: Wed, 15 Jul 2015 18:14:52 +0000
Message-ID: <8844.c121700538@nixpkgs.nixlore.dev>
In-Reply-To: <8844@nixpkgs.nixlore.dev>
References: <8844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8844#issuecomment-121700538
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see ~1.5k new failures in there (Hydra comparison to trunk). There are quite many due to ruby, and perhaps go on darwin (but that feels less important). We can still merge and fixup on master, as the total number of failures decreases sharply, mainly due to haskell stuff :-)

EDIT: now I'll also try to run on the branch.
