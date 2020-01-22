From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tensorflow: undefined symbols in python3.7/site-packages/tensorflow_core/contrib/tensor_forest/python/ops/_model_ops.so
Date: Wed, 22 Jan 2020 19:36:13 +0000
Message-ID: <77626.c577349835@nixpkgs.nixlore.dev>
In-Reply-To: <77626@nixpkgs.nixlore.dev>
References: <77626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77626#issuecomment-577349835
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau FWIW i'm not sure the bisect was even worth it. I think someone who actually understands bazel and knows the tensorflow build needs to look at the error. Neither applies to me ;(
