From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pew: 1.1.2 -> 1.2.0, fix build
Date: Tue, 07 Apr 2020 18:07:53 +0000
Message-ID: <84632.r389366717@nixpkgs.nixlore.dev>
In-Reply-To: <84632@nixpkgs.nixlore.dev>
References: <84632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84632#pullrequestreview-389366717
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] build package
```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/phoenix/.cache/nixpkgs-review/pr-84632/build.nix
[5 built, 23 copied (14.2 MiB), 4.8 MiB DL]
https://github.com/NixOS/nixpkgs/pull/84632
1 package built:
pew
```
- [x] binary works as far as output of the help text and asking for auto-addition to `.bashrc`

Reviewed-by: Emantor <Emantor@users.noreply.github.com>
