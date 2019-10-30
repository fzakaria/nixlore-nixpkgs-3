From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbdime: init at 1.0.6
Date: Wed, 30 Oct 2019 17:50:55 +0000
Message-ID: <61606.r309404370@nixpkgs.nixlore.dev>
In-Reply-To: <61606@nixpkgs.nixlore.dev>
References: <61606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61606#pullrequestreview-309404370
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
executables seem to work

```
[4 built, 17 copied (86.7 MiB), 12.2 MiB DL]
https://github.com/NixOS/nixpkgs/pull/61606
2 package were build:
python37Packages.nbdime python38Packages.nbdime
```

darwin build is broken by ipython, unrelated to this PR

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
