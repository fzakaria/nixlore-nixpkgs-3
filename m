From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Initialize Hound package / module
Date: Sun, 16 Oct 2016 15:21:07 +0000
Message-ID: <19498.c254053096@nixpkgs.nixlore.dev>
In-Reply-To: <19498@nixpkgs.nixlore.dev>
References: <19498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19498#issuecomment-254053096
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-env -f . -qa '*' --meta --xml --drv-path --show-trace
[...]
error: while querying the derivation named ‘go1.7-hound-unstable-20160919-f95e9a9’:
attribute ‘homepage’ missing, at /home/bfo/proj/code/forks/nixpkgs3/pkgs/development/tools/misc/hound/default.nix:19:28
```
