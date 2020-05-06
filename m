From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mxnet: use openblas, fix build
Date: Wed, 06 May 2020 19:58:36 +0000
Message-ID: <87118.c624858317@nixpkgs.nixlore.dev>
In-Reply-To: <87118@nixpkgs.nixlore.dev>
References: <87118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87118#issuecomment-624858317
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by modifying the `openblas` package (in the PR that's now linked to this thread), i was able to build this while only supplying `blas.provider`
