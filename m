From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils conflicts with itself (due to .dev output)
Date: Thu, 22 Sep 2016 13:35:29 +0000
Message-ID: <18839.c248904941@nixpkgs.nixlore.dev>
In-Reply-To: <18839@nixpkgs.nixlore.dev>
References: <18839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18839#issuecomment-248904941
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's the default Nix on NixOS 16.09 (as of a couple of days old, c02b9b93f6bff1dcebdb7b7148e405aec6e5df66):

```
$ nix-env --version
nix-env (Nix) 1.11.4
```
