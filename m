From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pybind11: Unify with pythonPackages.pybind11
Date: Wed, 27 Nov 2019 03:03:45 +0000
Message-ID: <74302.c558907305@nixpkgs.nixlore.dev>
In-Reply-To: <74302@nixpkgs.nixlore.dev>
References: <74302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74302#issuecomment-558907305
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

example failure:
```
  distutils.errors.DistutilsError: Could not find suitable distribution for Requirement.parse('pybind11>=2.2')
cannot build derivation '/nix/store/pcsz0i6rfngll7bypcbdmbsxxpzinmh0-python3.8-accupy-0.2.0.drv': 1 dependencies couldn't be built
```
