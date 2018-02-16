From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pybind11: init at 2.2.2
Date: Fri, 16 Feb 2018 10:31:28 +0000
Message-ID: <35027.c366199149@nixpkgs.nixlore.dev>
In-Reply-To: <35027@nixpkgs.nixlore.dev>
References: <35027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35027#issuecomment-366199149
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using this as a private overlay for some time now, I also got:
```nix
propagatedBuildInputs = [
  eigen
  python
  pythonPackages.numpy
  pythonPackages.pytest
  pythonPackages.scipy
];
```
TBH I don't recall why I did it that way. :-/ maybe I'll be able to look into this in the next days.
