From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 19.03: Awesome Window Manager exposes lgi incorrectly in its LUA_PATH (regression)
Date: Fri, 26 Apr 2019 03:27:31 +0000
Message-ID: <60232.c486912600@nixpkgs.nixlore.dev>
In-Reply-To: <60232@nixpkgs.nixlore.dev>
References: <60232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60232#issuecomment-486912600
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  lua environments

This seems like the way to solve #60229 as well.  Would `lua.withPackages` do the trick, or does a "lua environment" do something more?
