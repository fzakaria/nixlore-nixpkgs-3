From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: tasty-ant-xml is broken with ghc7103
Date: Sun, 22 Jan 2017 16:07:28 +0000
Message-ID: <22008.c274339874@nixpkgs.nixlore.dev>
In-Reply-To: <22008@nixpkgs.nixlore.dev>
References: <22008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22008#issuecomment-274339874
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`directory` and `filepath` are core libraries shipped by GHC. Apparently, current versions of `tasty-ant-xml` no longer support GHC 7.x.
