From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Coq package questions
Date: Wed, 25 Jan 2017 14:18:11 +0000
Message-ID: <14829.c275118864@nixpkgs.nixlore.dev>
In-Reply-To: <14829@nixpkgs.nixlore.dev>
References: <14829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14829#issuecomment-275118864
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl Loading Coq 8.6 with mathcomp, with `nix-shell -p coqPackages_8_6.mathcomp --run coqide` I can evaluate `Require Import mathcomp.ssreflect.ssrbool.` without a problem but `Require Import mathcomp.algebra.ssrnum.` gives me the error:
```
Error:
Compiled library mathcomp.algebra.ssrnum (in file /nix/store/x79bd0bkcx017da93vbhrvamcp878w7k-coq8.6-mathcomp-1.6.1/lib/coq/8.6/user-contrib/mathcomp/algebra/ssrnum.vo) makes inconsistent assumptions over library mathcomp.ssreflect.ssreflect
```
Do you observe the same problem?
