From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dobi: init at 0.8
Date: Thu, 10 Nov 2016 01:05:59 +0000
Message-ID: <20124.r7929690@nixpkgs.nixlore.dev>
In-Reply-To: <20124@nixpkgs.nixlore.dev>
References: <20124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20124#pullrequestreview-7929690
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This package generates a `$out/bin/script` binary. What's that used for? It's a very generic name and seems to fail to load some config to generate documentation?

If it's not useful for using dobi, please simply remove it for instance in the `postInstall` hook.
