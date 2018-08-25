From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BCC Python 3 Support
Date: Sat, 25 Aug 2018 10:59:13 +0000
Message-ID: <45619.c415961261@nixpkgs.nixlore.dev>
In-Reply-To: <45619@nixpkgs.nixlore.dev>
References: <45619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45619#issuecomment-415961261
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw on nixos-unstable at least bcc is configured with python3 :+1: 
```
    bcc = callPackage ../os-specific/linux/bcc {
      python = python3;
    };
```
