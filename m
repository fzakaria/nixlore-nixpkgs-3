From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: added CUDA 8.0 specific patches
Date: Mon, 28 Nov 2016 09:37:55 +0000
Message-ID: <20631.c263224870@nixpkgs.nixlore.dev>
In-Reply-To: <20631@nixpkgs.nixlore.dev>
References: <20631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20631#issuecomment-263224870
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor @joachifm @FRidh it appears as though OpenCV 3 uses tags instead of branches to manage their versions; therefore, it'd be difficult for them to append two new commits onto their 3.1.0 tag as rewriting history would cause massive rebasing. Therefore, @bjornfor 's solution should work for now.
If we won't merge this entire commit, can we at least merge the upgrade from GCC 4.9 to GCC 5? It does fix an error with compiling OpenEXR bindings.
