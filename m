From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: collisions with backports namespace package
Date: Wed, 01 Feb 2017 16:35:34 +0000
Message-ID: <22319.c276707381@nixpkgs.nixlore.dev>
In-Reply-To: <22319@nixpkgs.nixlore.dev>
References: <22319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22319#issuecomment-276707381
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `__init__.py` refers to [PEP 382](https://www.python.org/dev/peps/pep-0382/) which was rejected and was eventually replaced by PEP 420. Therefore, this is an upstream issue.

Even so, we could have a look at how to fix it for now.
