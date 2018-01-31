From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python CAN support
Date: Wed, 31 Jan 2018 23:12:12 +0000
Message-ID: <34473.r93118969@nixpkgs.nixlore.dev>
In-Reply-To: <34473@nixpkgs.nixlore.dev>
References: <34473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34473#pullrequestreview-93118969
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please put the derivations into spererate files inside `pkgs/development/python-modules` and use `callPackage`.
