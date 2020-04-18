From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace Bazaar with Breezy
Date: Sat, 18 Apr 2020 15:46:06 +0000
Message-ID: <80740.c615892526@nixpkgs.nixlore.dev>
In-Reply-To: <80740@nixpkgs.nixlore.dev>
References: <80740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80740#issuecomment-615892526
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like this is a packaging issue python3.pkgs.secretstorage pulls in dev outputs.

Strange, I dropped the `pygobject` from the `propagateBuildInputs` from secretstorage and everything still builds. This library is not even mentioned in the `setup.cfg` or `pyproject.toml`.
