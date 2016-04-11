From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Mon, 11 Apr 2016 10:16:58 +0000
Message-ID: <10851.c208269279@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-208269279
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_edited:_
@nbp could you explain (because of #14398) how and when in `python-packages.nix` we're supposed to use `self`. We now use `self` to refer to all Python packages. That seems good to me. However, some functions like `buildPythonPackage` and `buildPythonApplication` we do not use self for. I suppose because these are functions it is not important.
