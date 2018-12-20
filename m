From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv3: fix OpenCV issue 13207
Date: Thu, 20 Dec 2018 09:53:08 +0000
Message-ID: <52556.c448938781@nixpkgs.nixlore.dev>
In-Reply-To: <52556@nixpkgs.nixlore.dev>
References: <52556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52556#issuecomment-448938781
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason I couldn't merge this PR. Probably because ofborg is failing on the `x86_64-darwin` build. This is caused by the `openblas` dependency which fails to build. [I reported this upstream](https://github.com/xianyi/OpenBLAS/issues/1926). Since this is not caused by this PR and I tested this myself I just merged this manually in `master`.
