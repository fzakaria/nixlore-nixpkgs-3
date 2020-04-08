From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olive-editor 0.1.1 -> 0.1.2
Date: Wed, 08 Apr 2020 15:45:33 +0000
Message-ID: <84727.r390100533@nixpkgs.nixlore.dev>
In-Reply-To: <84727@nixpkgs.nixlore.dev>
References: <84727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84727#pullrequestreview-390100533
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] built on NixOS unstable
```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/phoenix/.cache/nixpkgs-review/pr-84727/build.nix
[3 built, 26 copied (237.8 MiB), 44.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/84727
1 package built:
olive-editor
```
- [x] tested binary with a video file, import and playback worked.

Reviewed-by: Emantor <Emantor@users.noreply.github.com>
