From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [WIP] vscodium: init at 1.33.1
Date: Wed, 15 May 2019 15:56:36 +0000
Message-ID: <60423.c492715056@nixpkgs.nixlore.dev>
In-Reply-To: <60423@nixpkgs.nixlore.dev>
References: <60423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60423#issuecomment-492715056
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, thanks. What's pname?

Just another way to set name with version. These two are equivalent:
```nix
stdenv.mkDerivation {
  name = "example-1.0.0";
  # ...
}
```
```nix
stdenv.mkDerivation {
  pname = "example";
  version = "1.0.0";
  # ...
}
```
