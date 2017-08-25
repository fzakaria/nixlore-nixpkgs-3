From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonpackages.thrift: 0.9.3 -> 0.10.0
Date: Fri, 25 Aug 2017 14:00:19 +0000
Message-ID: <28507.c324928634@nixpkgs.nixlore.dev>
In-Reply-To: <28507@nixpkgs.nixlore.dev>
References: <28507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28507#issuecomment-324928634
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's not have multiple versions of one package inside `python-packages.nix`, because that will open the possibility again for collisions.

If our current packages break with the new version, then I think we should stick with the current version of `thrift`, unless its very outdated/broken/insecure.
