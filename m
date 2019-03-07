From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.conduit-extra broken on master
Date: Thu, 07 Mar 2019 07:42:51 +0000
Message-ID: <47218.c470420052@nixpkgs.nixlore.dev>
In-Reply-To: <47218@nixpkgs.nixlore.dev>
References: <47218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47218#issuecomment-470420052
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe just a transient problem on the builder.

Other people have [observed the same issue when compiling with `stack`](https://github.com/snoyberg/conduit/issues/385#issuecomment-450348192), so the failure is probably not specific to Nix. The problem has been reported in https://github.com/snoyberg/conduit/issues/385 a long time ago, but no fix has materialized yet.
