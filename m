From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: fix darwin hash
Date: Fri, 07 Sep 2018 20:20:59 +0000
Message-ID: <46338.c419554937@nixpkgs.nixlore.dev>
In-Reply-To: <46338@nixpkgs.nixlore.dev>
References: <46338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46338#issuecomment-419554937
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why the hash has changed but I confirm it is `1l8y9i8vhibhwbn5kn5qp722q4dcx464kymlzy2bkmhiqbxnnkkw` indeed.

```
rasen@omicron ~> nix-prefetch-url https://kubernetes-helm.storage.googleapis.com/helm-v2.10.0-darwin-amd64.tar.gz
path is '/nix/store/yj20cdhjr08nqryhh76vwhqjrr6a8lp6-helm-v2.10.0-darwin-amd64.tar.gz'
1l8y9i8vhibhwbn5kn5qp722q4dcx464kymlzy2bkmhiqbxnnkkw
```
