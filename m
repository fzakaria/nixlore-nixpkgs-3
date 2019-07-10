From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ghc` does not support Unicode, reports locale encoding ASCII.
Date: Wed, 10 Jul 2019 20:47:55 +0000
Message-ID: <64603.c510222974@nixpkgs.nixlore.dev>
In-Reply-To: <64603@nixpkgs.nixlore.dev>
References: <64603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64603#issuecomment-510222974
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can also do ```export LANG=C.UTF-8``` to get non-localized unicode support though. See https://github.com/NixOS/nixpkgs/pull/58009 and https://github.com/NixOS/nixpkgs/pull/61202 for info on that
