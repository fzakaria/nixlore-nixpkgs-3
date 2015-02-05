From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Port over Haskell fixes relating to Darwin to NG
Date: Thu, 05 Feb 2015 00:45:45 +0000
Message-ID: <6162.c72972954@nixpkgs.nixlore.dev>
In-Reply-To: <6162@nixpkgs.nixlore.dev>
References: <6162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6162#issuecomment-72972954
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the build and tests succeed, I get this error:

```
error: install_name_tool: for: /nix/store/hn30lg7hkm6dnn45x1v0kxiaak3frgv9-git-annex-5.20150113/bin/git-annex-shell (for architecture x86_64) option "-add_rpath /nix/store/hn30lg7hkm6dnn45x1v0kxiaak3frgv9-git-annex-5.20150113/lib/ghc-7.8.4/git-annex-5.20150113" would duplicate path, file already has LC_RPATH for: /nix/store/hn30lg7hkm6dnn45x1v0kxiaak3frgv9-git-annex-5.20150113/lib/ghc-7.8.4/git-annex-5.20150113
```
