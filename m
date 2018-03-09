From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeorion: fix build
Date: Fri, 09 Mar 2018 19:39:45 +0000
Message-ID: <36659.c371924010@nixpkgs.nixlore.dev>
In-Reply-To: <36659@nixpkgs.nixlore.dev>
References: <36659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36659#issuecomment-371924010
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, the upstream patch didn't apply properly (and caused build failures), so I patched the stuff manually for the stable version (the fix is in upstream only available for `unstable-master`)
