From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jmol: 14.29.17 -> 14.29.19
Date: Fri, 07 Sep 2018 03:06:31 +0000
Message-ID: <46268.c419307670@nixpkgs.nixlore.dev>
In-Reply-To: <46268@nixpkgs.nixlore.dev>
References: <46268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46268#issuecomment-419307670
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46268&attempt_id=136e11fa-83d6-4db0-bbd3-3ea4ded32801)

Attempted: jmol

Partial log (click to expand)
```
  inflating: /nix/store/wk9f1qixirpwx9d50a2763rwnr7bj7k2-jmol-14.29.19/share/jsmol/testjsv_predict.htm
  inflating: /nix/store/wk9f1qixirpwx9d50a2763rwnr7bj7k2-jmol-14.29.19/share/jsmol/testsave.htm
  inflating: /nix/store/wk9f1qixirpwx9d50a2763rwnr7bj7k2-jmol-14.29.19/share/jsmol/validation.htm
  inflating: /nix/store/wk9f1qixirpwx9d50a2763rwnr7bj7k2-jmol-14.29.19/share/jsmol/vibrate.htm
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wk9f1qixirpwx9d50a2763rwnr7bj7k2-jmol-14.29.19/bin
patching script interpreter paths in /nix/store/wk9f1qixirpwx9d50a2763rwnr7bj7k2-jmol-14.29.19
/nix/store/wk9f1qixirpwx9d50a2763rwnr7bj7k2-jmol-14.29.19/bin/jmol: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/wk9f1qixirpwx9d50a2763rwnr7bj7k2-jmol-14.29.19/share/jmol/jmol.sh: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
```
