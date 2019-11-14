From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgitPrivate: Remove fetcher
Date: Thu, 14 Nov 2019 17:33:54 +0000
Message-ID: <73406.r317135015@nixpkgs.nixlore.dev>
In-Reply-To: <73406@nixpkgs.nixlore.dev>
References: <73406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73406#pullrequestreview-317135015
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

only mention is the package itself
```
[09:33:24] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ rg fetchgitPrivate
pkgs/top-level/all-packages.nix
253:  fetchgitPrivate = callPackage ../build-support/fetchgit/private.nix { };
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
