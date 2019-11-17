From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smu: init at 1.5
Date: Sun, 17 Nov 2019 08:42:27 +0000
Message-ID: <73517.r318007560@nixpkgs.nixlore.dev>
In-Reply-To: <73517@nixpkgs.nixlore.dev>
References: <73517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73517#pullrequestreview-318007560
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
commits LGTM
outputs LGTM
repo looks.... somewhat active
executable shows usage

```
[3 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/73517
1 package were build:
smu
```
```
[nix-shell:~/.cache/nix-review/pr-73517]$ nix path-info -Sh ./results/smu
/nix/store/cpgz4fc1pvpkchklkk1vnx6vigsfcxmg-smu   26.9M
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
