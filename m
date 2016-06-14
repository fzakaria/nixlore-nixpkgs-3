From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Rust and cargo improvements
Date: Tue, 14 Jun 2016 20:26:23 +0000
Message-ID: <16052.c226005369@nixpkgs.nixlore.dev>
In-Reply-To: <16052@nixpkgs.nixlore.dev>
References: <16052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16052#issuecomment-226005369
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like there is an issue with evaluating the package set:

```
% nix-env -f . -qa
error: getting status of ‘/home/moritz/dev/nixpkgs/pkgs/development/tools/build-managers/cargo’: No such file or directory
```
