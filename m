From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchhg: add option to fetch hg subrepos
Date: Wed, 29 Apr 2015 10:26:24 +0000
Message-ID: <7235.c97380508@nixpkgs.nixlore.dev>
In-Reply-To: <7235@nixpkgs.nixlore.dev>
References: <7235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7235#issuecomment-97380508
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. You need to rebase on master to resolve the conflict. Also a rough estimate:

```
find ~nixpkgs -iname "*.nix" -exec grep -l "src = fetchhg" {} \; | wc -l                                                           
15
```
