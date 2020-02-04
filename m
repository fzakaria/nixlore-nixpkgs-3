From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyosmium: init at 2.15.3
Date: Tue, 04 Feb 2020 23:49:57 +0000
Message-ID: <79241.r353384007@nixpkgs.nixlore.dev>
In-Reply-To: <79241@nixpkgs.nixlore.dev>
References: <79241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79241#pullrequestreview-353384007
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This derivation is a Python library (it's placed in `pkgs/development/python-modules/...` and uses `buildPythonPackage`) but nonetheless brings to executables with it:
- `pyosmium-get-changes`
- `pyosmium-up-to-date`

Is that intended and acceptable or should they be split out into a separate application derivation?
