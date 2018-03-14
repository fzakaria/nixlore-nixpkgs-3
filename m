From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glibc: don't use bootstrap libgcc_s
Date: Wed, 14 Mar 2018 03:04:09 +0000
Message-ID: <36948.c372889483@nixpkgs.nixlore.dev>
In-Reply-To: <36948@nixpkgs.nixlore.dev>
References: <36948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36948#issuecomment-372889483
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build log of the failure, for the curious: https://gist.github.com/dtzWill/9aea1fb5695788fcb0a63c96f32d36d4

This is the error we currently find w/trying to use clang as a cross-compiler, which is what started me looking into all of this :).

cc #36867
