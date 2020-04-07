From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] effitask: init at 1.4.0
Date: Tue, 07 Apr 2020 11:00:18 +0000
Message-ID: <84291.c610321334@nixpkgs.nixlore.dev>
In-Reply-To: <84291@nixpkgs.nixlore.dev>
References: <84291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84291#issuecomment-610321334
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Emantor i'm on stable.

nixpkgs-review has the same version. 

```
$ nix run -f channel:nixos-19.09 nixpkgs-review
$ which nixpkgs-review
/nix/store/35vbwh8hmy935xhh6xd5x65c74iz597g-nixpkgs-review-2.2.0/bin/nixpkgs-review

$ nix run -f channel:nixos-unstable nixpkgs-review
$ which nixpkgs-review
/nix/store/9ywlmbslln9va0i2kmbj9gz1bdc40a44-nixpkgs-review-2.2.0/bin/nixpkgs-review
```

Maybe the Nix version?

```
$ nix --version
nix (Nix) 2.3.3
```
