From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.handout: init at 1.0.0
Date: Thu, 15 Aug 2019 17:44:40 +0000
Message-ID: <66263.r275571443@nixpkgs.nixlore.dev>
In-Reply-To: <66263@nixpkgs.nixlore.dev>
References: <66263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66263#pullrequestreview-275571443
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
leaf package

```
[3 built, 26 copied (78.9 MiB), 15.6 MiB DL]
https://github.com/NixOS/nixpkgs/pull/66263
1 package were build:
python37Packages.handout
```
python3.{5,6} versions work as well
```
[nix-shell:~/.cache/nix-review/pr-66263]$ nix build -f ./nixpkgs/ python35Packages.handout python36Packages.handout
[2 built]
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
