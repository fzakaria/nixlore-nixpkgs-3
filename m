From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mxnet: 1.1.0 -> 1.2.1
Date: Tue, 04 Sep 2018 09:15:50 +0000
Message-ID: <46026.c418298370@nixpkgs.nixlore.dev>
In-Reply-To: <46026@nixpkgs.nixlore.dev>
References: <46026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46026#issuecomment-418298370
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46026&attempt_id=0dfdcf0c-e12f-41d9-8146-6d7d05f4f597)

Attempted: mxnet, python36Packages.mxnet, python27Packages.mxnet

Partial log (click to expand)
```
/nix/store/8ng1kdflixqzwwbd705nlm1ry4pwfmcp-python3.6-bootstrapped-pip-18.0/lib/python3.6/site-packages/wheel/metadata.py:16: DeprecationWarning: invalid escape sequence \s
  EXTRA_RE = re.compile("""^(?P<package>.*?)(;\s*(?P<condition>.*?)(extra == '(?P<extra>.*?)')?)$""")
installing
/build/apache-mxnet-src-1.2.1-incubating/python/dist /build/apache-mxnet-src-1.2.1-incubating/python
Processing ./mxnet-1.2.1-py3-none-any.whl
Collecting numpy<=1.15.0,>=1.8.2 (from mxnet==1.2.1)
  Could not find a version that satisfies the requirement numpy<=1.15.0,>=1.8.2 (from mxnet==1.2.1) (from versions: )
No matching distribution found for numpy<=1.15.0,>=1.8.2 (from mxnet==1.2.1)
builder for '/nix/store/m828ragaw6nwf6kbnzsmqg4kzi8qivmj-python3.6-mxnet-1.2.1.drv' failed with exit code 1
error: build of '/nix/store/4b5ngv028n14aq0d5z7gk5qfrar9gdk1-python2.7-mxnet-1.2.1.drv', '/nix/store/m828ragaw6nwf6kbnzsmqg4kzi8qivmj-python3.6-mxnet-1.2.1.drv' failed
```
