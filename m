From: "haslersn" <haslersn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix run doesn't set PYTHONPATH
Date: Thu, 14 Feb 2019 20:57:45 +0000
Message-ID: <35627.c463793192@nixpkgs.nixlore.dev>
In-Reply-To: <35627@nixpkgs.nixlore.dev>
References: <35627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35627#issuecomment-463793192
X-GitHub-Login: haslersn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The purpose of `nix-shell` and `nix run` is different. The former is used for development purposes and therefore runs a setup hook which sets up `PYTHONPATH`. The latter is solely for running applications and therefore does not.

`nix` is the more modern command (allowing e.g. positional parameters with `nix run [..] -c`). It would be nice to also have that modern CLI for `nix-build`/`nix-shell`.
