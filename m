From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smtube: 18.11.0 -> 19.6.0
Date: Wed, 03 Jul 2019 00:28:34 +0000
Message-ID: <64207.r257210793@nixpkgs.nixlore.dev>
In-Reply-To: <64207@nixpkgs.nixlore.dev>
References: <64207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64207#pullrequestreview-257210793
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`$ nix-review pr 64207` passes
diff LGTM
binary works

```
$ nix build --no-link --keep-going --max-jobs 8 --option build-use-sandbox true -f /home/jon/.cache/nix-review/pr-64207-1/build.nix
https://github.com/NixOS/nixpkgs/pull/64207
1 package were build:
smtube
```
```
./results/smtube/bin/smtube
...
# opens browsing window
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
