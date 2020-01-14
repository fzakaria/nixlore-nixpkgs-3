From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tensorflow: undefined symbols in python3.7/site-packages/tensorflow_core/contrib/tensor_forest/python/ops/_model_ops.so
Date: Tue, 14 Jan 2020 13:06:22 +0000
Message-ID: <77626.c574164608@nixpkgs.nixlore.dev>
In-Reply-To: <77626@nixpkgs.nixlore.dev>
References: <77626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77626#issuecomment-574164608
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While bisecting through nixpkgs I can already tell that none of the 1.15.0 versions seem to have ever "worked" (regarding the described bug). I am still trying to figure out if that bug was introduced before 1.15.0 but that will likely require a lot more hours of churning through nixpkgs.
