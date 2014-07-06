From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchman: new package
Date: Sun, 06 Jul 2014 19:53:42 +0000
Message-ID: <3190.c48124180@nixpkgs.nixlore.dev>
In-Reply-To: <3190@nixpkgs.nixlore.dev>
References: <3190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3190#issuecomment-48124180
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan, Yes, I think it should be removed. A PR would be nice.

When it is possible to specify config file at runtime, there is no need to make it (also) build-time configurable in the nix-expression (IMHO). Users (real users or a NixOS module) would most likely use $WATCHMAN_CONFIG_FILE instead of rebuilding the package anyway.
