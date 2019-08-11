From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-expand: 0.4.12 -> 0.4.13
Date: Sun, 11 Aug 2019 16:45:18 +0000
Message-ID: <66485.r273471267@nixpkgs.nixlore.dev>
In-Reply-To: <66485@nixpkgs.nixlore.dev>
References: <66485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66485#pullrequestreview-273471267
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doesn't seem to be usable by default:

```
[nix-shell:/home/jon/.cache/nix-review/pr-66485]$ ./results/cargo-expand/bin/cargo-expand --help
error: no such subcommand: `+nightly`
```
