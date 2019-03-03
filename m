From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt511.qtwebkit: fix on darwin
Date: Sun, 03 Mar 2019 16:01:28 +0000
Message-ID: <55983.c469036426@nixpkgs.nixlore.dev>
In-Reply-To: <55983@nixpkgs.nixlore.dev>
References: <55983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55983#issuecomment-469036426
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds with
```
nix-review pr  --build-args "--option build-use-sandbox false" 55983 -p qt511.qtwebkit -p qt59.qtwebkit
```
