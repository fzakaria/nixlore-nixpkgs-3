From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: MetadataCheck related build failures
Date: Sun, 27 Dec 2026 12:50:58 +0000
Message-ID: <608011.c8120731166@nixpkgs.nixlore.dev>
In-Reply-To: <608011@nixpkgs.nixlore.dev>
References: <608011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608011#issuecomment-8120731166
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bjornfor: python3Packages.usbtmc

```
$ nix-build -A python3Packages.usbtmc
[...]
Executing pythonMetadataCheckPhase
No package metadata was found for usbtmc
This usually means that the derivation's pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
[...]
```

What to do for packages that have no metadata?
