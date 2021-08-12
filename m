From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RPostgres rPackage error
Date: Thu, 12 Aug 2021 18:23:14 +0000
Message-ID: <46208.c897869170@nixpkgs.nixlore.dev>
In-Reply-To: <46208@nixpkgs.nixlore.dev>
References: <46208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46208#issuecomment-897869170
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I don't think it has to do with the version of nix. I can reproduce your error with the latest version of release-21.05.

```
NIX_PATH=nixpkgs=https://github.com/nixos/nixpkgs/archive/ad6e733d633802620b5eec9be91e837973eac18a.tar.gz nix-shell testr.nix
```
