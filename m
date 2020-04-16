From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drill: init at 0.5.0
Date: Thu, 16 Apr 2020 11:47:37 +0000
Message-ID: <85320.r394553014@nixpkgs.nixlore.dev>
In-Reply-To: <85320@nixpkgs.nixlore.dev>
References: <85320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85320#pullrequestreview-394553014
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] checked license
- [x] build package on NixOS unstable
```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/phoenix/.cache/nixpkgs-review/pr-85320/build.nix
[4 built, 21 copied (807.1 MiB), 247.3 MiB DL]
https://github.com/NixOS/nixpkgs/pull/85320
1 package built:
drill
```
- [x] program works in so far that it outputs its help section

Reviewed-by: Emantor <Emantor@users.noreply.github.com>
