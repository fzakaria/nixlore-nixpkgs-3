From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow build fails on master
Date: Wed, 03 Jan 2018 13:49:04 +0000
Message-ID: <31492.c355015783@nixpkgs.nixlore.dev>
In-Reply-To: <31492@nixpkgs.nixlore.dev>
References: <31492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31492#issuecomment-355015783
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My build demands the same hash as @globin 's. Because tensorflow is anyway broken in master, I'd propose to go with this patch until we build a better understanding of what's going on. (The alternative would be to rollback to a wheel-based pre-build of tensorflow).
