From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix mkpasswd: use the git repository
Date: Wed, 21 May 2014 04:12:04 +0000
Message-ID: <2673.c43710639@nixpkgs.nixlore.dev>
In-Reply-To: <2673@nixpkgs.nixlore.dev>
References: <2673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2673#issuecomment-43710639
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I'll just note that this fix should propagate automatically - soon, Hydra will pick up the changesets for both `master` and `release-14.04`, and it will build and push out new ISOs. So now we just need to wait a little while and it should be fine.
