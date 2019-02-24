From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terra: 2016-06-09 -> 1.0.0-beta1
Date: Sun, 24 Feb 2019 05:17:27 +0000
Message-ID: <52624.c466735277@nixpkgs.nixlore.dev>
In-Reply-To: <52624@nixpkgs.nixlore.dev>
References: <52624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52624#issuecomment-466735277
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alesguzik If upstream has a differentiation between stable and unstable releases, we try to provide the stable version in nixpkgs. It looks like this is an unstable version, so it shouldn't be packaged as the main version. If it is necessary to provide this version as a dependency, I think it should be under a different top-level attrpath name like `terra_1.0.0-beta1`.

I'm going to close this as is, but feel free to disagree here, and anyone should feel free to reopen if they disagree.
