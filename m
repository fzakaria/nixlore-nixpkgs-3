From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgitPrivate: Remove fetcher
Date: Thu, 19 Dec 2019 03:14:24 +0000
Message-ID: <73406.c567312280@nixpkgs.nixlore.dev>
In-Reply-To: <73406@nixpkgs.nixlore.dev>
References: <73406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73406#issuecomment-567312280
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@takeda 
```  
  buildGoPackage = pkgs.buildGoPackage.override {
    go = pkgs.go_1_13;
    fetchgit = builtins.fetchGit;
  };
```
