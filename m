From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pruneLibtoolFiles: init setup hook
Date: Mon, 11 Jun 2018 15:36:28 +0000
Message-ID: <41819.c396287078@nixpkgs.nixlore.dev>
In-Reply-To: <41819@nixpkgs.nixlore.dev>
References: <41819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41819#issuecomment-396287078
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the record, triton has opted to discover and replace -L flags in libtool and pkgconfig files: https://github.com/triton/triton/blob/a8b6386c/pkgs/build-support/setup-hooks/absolute-libtool.sh . (This works for closure reduction too because original -L flags are deleted.)

One thing I've found though is that sometimes "-R" is used as well. See e93a8cba4a00e8b1ca5be16c69f2d2adb193aa90.
