From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codimd: update patch and fix test
Date: Wed, 10 Oct 2018 12:42:15 +0000
Message-ID: <48075.c428556483@nixpkgs.nixlore.dev>
In-Reply-To: <48075@nixpkgs.nixlore.dev>
References: <48075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48075#issuecomment-428556483
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of specifying the patch which links to $PR (which breaks the package each time you update or force-push that branch) it might be better to reference the actual commit from your codimd fork.
