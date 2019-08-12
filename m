From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.pytest_3: drop
Date: Mon, 12 Aug 2019 20:30:45 +0000
Message-ID: <66376.r273932893@nixpkgs.nixlore.dev>
In-Reply-To: <66376@nixpkgs.nixlore.dev>
References: <66376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66376#pullrequestreview-273932893
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not related to your changes, but can you change bonfire and datasette to using python2, i get this error when trying to run them:

```
[nix-shell:~/.cache/nix-review/pr-66376-1]$ ./results/bonfire/bin/bonfire
Error in sitecustomize; set PYTHONVERBOSE for traceback:
ImportError: This package should not be accessible on Python 3. Either you are trying to run from the python-future src folder or your installation of python-future is corrupted.
...
```
```
[nix-shell:~/.cache/nix-review/pr-66376-1]$ ./results/bonfire/bin/bonfire
Error in sitecustomize; set PYTHONVERBOSE for traceback:
ImportError: This package should not be accessible on Python 3. Either you are trying to run from the python-future src folder or your installation of python-future is corrupted.
...
```
