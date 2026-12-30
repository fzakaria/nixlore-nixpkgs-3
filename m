From: "i-love-lean" <i-love-lean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libkrunfw: 5.5.0 -> 6.0.0
Date: Wed, 30 Dec 2026 18:16:52 +0000
Message-ID: <599472.c8230302609@nixpkgs.nixlore.dev>
In-Reply-To: <599472@nixpkgs.nixlore.dev>
References: <599472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599472#issuecomment-8230302609
X-GitHub-Login: i-love-lean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230181652.gtAoIFnmuEZGuX2ry4lJ40H5eNpyQ2KsBculeKWYp34@z>

6.1.1 has also been released: https://github.com/libkrun/libkrunfw/releases#release-v6.1.1

libkrunfw 6.x has a new TSI implementation that needs libkrun 2.0 and isn't compatible with libkrun 1.19, so I think we should either make this a new package (which is what Arch Linux did) or wait until crun and other packages that use libkrun all support libkrun 2.0, and then update both libkrun and libkrunfw in a single PR.
