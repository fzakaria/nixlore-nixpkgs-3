From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make the gamin patches local.
Date: Tue, 20 Nov 2012 22:46:10 +0000
Message-ID: <146.c10577331@nixpkgs.nixlore.dev>
In-Reply-To: <146@nixpkgs.nixlore.dev>
References: <146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146#issuecomment-10577331
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jcumming, this patch cannot be merged automatically. I guess, someone else messed with the expression in the meantime. Can you check whether the patch is still necessary and re-base it to the current version of Nixpkgs if that's the case?

Heh. The conflict comes from commit 7dd1e71c

I'm not sure if the right thing is to take a local copy of the one patch, or to keep the infrastructure around to track a patch series, should the need arise. 

It works now, so I'm happy to close.
