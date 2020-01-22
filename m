From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tensorflow: undefined symbols in python3.7/site-packages/tensorflow_core/contrib/tensor_forest/python/ops/_model_ops.so
Date: Wed, 22 Jan 2020 19:16:48 +0000
Message-ID: <77626.c577341615@nixpkgs.nixlore.dev>
In-Reply-To: <77626@nixpkgs.nixlore.dev>
References: <77626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77626#issuecomment-577341615
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An package init can't really be the first bad commit. What do you do when tf doesn't build? You should probably git bisect skip then.

What makes you say that? It builds. The error is _at runtime_ and there is no test that would reveal this. So I would say this could definitely be broken from the very beginning.
