From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent kerberos changes do not work on Darwin
Date: Thu, 01 Jan 2015 17:26:01 +0000
Message-ID: <5512.c68492297@nixpkgs.nixlore.dev>
In-Reply-To: <5512@nixpkgs.nixlore.dev>
References: <5512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5512#issuecomment-68492297
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I still get:

```
while evaluating the attribute ‘buildPhase’ of the derivation ‘serf-1.3.7’ at "/Users/johnw/src/nixpkgs/pkgs/development/libraries/serf/default.nix":4:3:
cannot coerce null to a string, at "/Users/johnw/src/nixpkgs/pkgs/development/libraries/serf/default.nix":19:16
```
