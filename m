From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing "ruby" does not provide "bundler", but the helptext says so.
Date: Fri, 18 Dec 2015 08:30:03 +0000
Message-ID: <8445.c165713424@nixpkgs.nixlore.dev>
In-Reply-To: <8445@nixpkgs.nixlore.dev>
References: <8445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8445#issuecomment-165713424
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be fixed for me, because the helptext refers to attribute path, not package name:

```
$ bundler
The program ‘bundler’ is currently not installed. You can install it by typing:
  nix-env -iA nixos.bundler_HEAD
```
