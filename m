From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: collisions with backports namespace package
Date: Wed, 01 Feb 2017 16:32:29 +0000
Message-ID: <22319.c276706455@nixpkgs.nixlore.dev>
In-Reply-To: <22319@nixpkgs.nixlore.dev>
References: <22319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22319#issuecomment-276706455
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [PEP 420](https://www.python.org/dev/peps/pep-0420/#specification) namespace packages shouldn't have an `__init__.py`
