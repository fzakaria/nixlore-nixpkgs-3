From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pybind11: Unify with pythonPackages.pybind11
Date: Thu, 28 Nov 2019 20:03:00 +0000
Message-ID: <74302.c559594383@nixpkgs.nixlore.dev>
In-Reply-To: <74302@nixpkgs.nixlore.dev>
References: <74302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74302#issuecomment-559594383
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> example failure:
> 
> ```
>   distutils.errors.DistutilsError: Could not find suitable distribution for Requirement.parse('pybind11>=2.2')
> cannot build derivation '/nix/store/pcsz0i6rfngll7bypcbdmbsxxpzinmh0-python3.8-accupy-0.2.0.drv': 1 dependencies couldn't be built
> ```

@jonringer Sorry for opening this PR before it was ready. I think it's now in a state where it should do as advertised. Do you mind taking a look again? :)
