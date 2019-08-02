From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupatch: update links to patches
Date: Fri, 02 Aug 2019 08:41:43 +0000
Message-ID: <65687.c517615081@nixpkgs.nixlore.dev>
In-Reply-To: <65687@nixpkgs.nixlore.dev>
References: <65687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65687#issuecomment-517615081
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.  And I'm really sorry for not noticing.  I saw that Borg removed the rebuild labels, and I distinctly remember checking locally for causing a rebuild, but clearly I made a mistake somewhere.

I pushed your patch, also fixing the other branches that got the change (staging-next, openssl-1.1, release-19.03), and cancelled even more Hydra evaluations.  _The new evaluations will take some time for Hydra to realize the builds are the same as in some previous evals (but not the last)._
