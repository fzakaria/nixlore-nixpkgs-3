From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openldap: 2.4.44 -> 2.4.45 ; minikube: 0.19.1 -> 0.20.0
Date: Thu, 22 Jun 2017 15:22:15 +0000
Message-ID: <26766.c310413203@nixpkgs.nixlore.dev>
In-Reply-To: <26766@nixpkgs.nixlore.dev>
References: <26766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26766#issuecomment-310413203
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will do

Edit: Or, I would, if `nox-review` didn't do this to me:
```
λ nox-review wip                                                                                                                                           ≠
Traceback (most recent call last):
  File "/nix/store/prfzq2z1nk95jklmzaabdbnnsyqgwk8k-nox-0.0.5/bin/.nox-review-wrapped", line 8, in <module>
    from nox.review import cli
  File "/nix/store/prfzq2z1nk95jklmzaabdbnnsyqgwk8k-nox-0.0.5/lib/python3.6/site-packages/nox/review.py", line 9, in <module>
    from .nixpkgs_repo import get_repo, packages, packages_for_sha
  File "/nix/store/prfzq2z1nk95jklmzaabdbnnsyqgwk8k-nox-0.0.5/lib/python3.6/site-packages/nox/nixpkgs_repo.py", line 5, in <module>
    from .cache import region
  File "/nix/store/prfzq2z1nk95jklmzaabdbnnsyqgwk8k-nox-0.0.5/lib/python3.6/site-packages/nox/cache.py", line 1, in <module>
    from dogpile.cache import make_region
ModuleNotFoundError: No module named 'dogpile.cache'
```
Edit: Should we send this to `staging` ?
