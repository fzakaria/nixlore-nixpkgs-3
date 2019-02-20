From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't use `encoding-io` in `ghcWithPackages`
Date: Wed, 20 Feb 2019 12:57:03 +0000
Message-ID: <55854.c465562945@nixpkgs.nixlore.dev>
In-Reply-To: <55854@nixpkgs.nixlore.dev>
References: <55854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55854#issuecomment-465562945
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For every package `foo` on Hackage, you can expect `haskellPackages.foo` to exist. You have a pretty good chance that it will build if the upstream package builds, too, but you cannot expect that.
