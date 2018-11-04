From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: Add shell completions
Date: Sun, 04 Nov 2018 13:01:42 +0000
Message-ID: <49714.c435667730@nixpkgs.nixlore.dev>
In-Reply-To: <49714@nixpkgs.nixlore.dev>
References: <49714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49714#issuecomment-435667730
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There you go!

Sample deprecation message:

```
$ nix-build -A dhall
trace: addOptparseApplicativeCompletionScripts is deprecated in favor of generateOptparseApplicativeCompletion. Please change dhall-1.15.1 to use the latter or its plural form.
/nix/store/4d8vgi6nv6grch9f1mysn97099qkw8y0-dhall-1.15.1
```
