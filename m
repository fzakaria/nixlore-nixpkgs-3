From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix.optimise service
Date: Tue, 13 Sep 2016 05:24:51 +0000
Message-ID: <18378.c246577662@nixpkgs.nixlore.dev>
In-Reply-To: <18378@nixpkgs.nixlore.dev>
References: <18378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18378#issuecomment-246577662
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we do have an use case here because `auto-optimise-store` will slow down some store operations and optimizing in regular intervals may make more sense for some users with big stores or system closures.

If you fix the outstanding issues I would love to merge this.
