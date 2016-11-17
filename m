From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: change default to 3.9
Date: Thu, 17 Nov 2016 13:00:13 +0000
Message-ID: <20461.c261240625@nixpkgs.nixlore.dev>
In-Reply-To: <20461@nixpkgs.nixlore.dev>
References: <20461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20461#issuecomment-261240625
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: while querying the derivation named ‘clang-wrapper-wrapper-3.9.0’:
while evaluating the attribute ‘buildCommand’ of the derivation ‘clang-wrapper-wrapper-3.9.0’ at /home/rasen/.nox/nixpkgs/pkgs/build-support/cc-wrapper/default.nix:40:3:
attribute ‘gcc’ missing, at /home/rasen/.nox/nixpkgs/pkgs/build-support/cc-wrapper/default.nix:194:38
```
