From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mxnet: use openblas, fix build
Date: Wed, 06 May 2020 19:16:48 +0000
Message-ID: <87118.c624838709@nixpkgs.nixlore.dev>
In-Reply-To: <87118@nixpkgs.nixlore.dev>
References: <87118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87118#issuecomment-624838709
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a big fan of having to do both `blas blas.provider`, is there a way that we can `symLinkJoin` (or something else) them so that people only need to specify `blas`
