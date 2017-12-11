From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] Python language server provider
Date: Mon, 11 Dec 2017 03:53:47 +0000
Message-ID: <31180.r82383769@nixpkgs.nixlore.dev>
In-Reply-To: <31180@nixpkgs.nixlore.dev>
References: <31180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31180#pullrequestreview-82383769
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux
```
  Retrying (Retry(total=0, connect=None, read=None, redirect=None)) after connection broken by 'NewConnectionError('<pip._vendor.requests.packages.urllib3.connection.VerifiedHTTPSConnection object at 0x7ffff0dfaf28>: Failed to establish a new connection: [Errno -2] Name or service not known',)': /simple/snowballstemmer/
  Could not find a version that satisfies the requirement snowballstemmer (from pydocstyle==2.1.1) (from versions: )
No matching distribution found for snowballstemmer (from pydocstyle==2.1.1)

python installed: The directory '/homeless-shelter/.cache/pip/http' or its parent directory is not owned by the current user and the cache has been disabled. Please check the permissions and owner of that directory. If executing pip with sudo, you may want sudo's -H flag.
___________________________________ summary ____________________________________
ERROR:   python: InvocationError: /tmp/nix-build-pydocstyle-2.1.1.drv-0/pydocstyle-2.1.1/.tox/python/bin/pip install /tmp/nix-build-pydocstyle-2.1.1.drv-0/pydocstyle-2.1.1/.tox/dist/pydocstyle-2.1.1.zip (see /tmp/nix-build-pydocstyle-2.1.1.drv-0/pydocstyle-2.1.1/.tox/python/log/python-1.log)
builder for ‘/nix/store/6add2im972kc596r4f01bsya6ml7kixz-pydocstyle-2.1.1.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/9hf7aql4rwxjjdi7pfp7414j7kzl9jd8-python-language-server-0.10.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/9hf7aql4rwxjjdi7pfp7414j7kzl9jd8-python-language-server-0.10.0.drv’ failed
```
