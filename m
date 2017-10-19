From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: 1.1.16 -> 1.1.17, build with stack protector
Date: Thu, 19 Oct 2017 21:12:14 +0000
Message-ID: <30591.c338039509@nixpkgs.nixlore.dev>
In-Reply-To: <30591@nixpkgs.nixlore.dev>
References: <30591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30591#issuecomment-338039509
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested bootstrap-tools with:

```
$ nix-build pkgs/stdenv/linux/make-bootstrap-tools.nix -A test
```

since musl is used there.
