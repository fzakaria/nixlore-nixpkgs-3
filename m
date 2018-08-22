From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: update default 5 -> 6
Date: Wed, 22 Aug 2018 19:40:08 +0000
Message-ID: <39986.c415154597@nixpkgs.nixlore.dev>
In-Reply-To: <39986@nixpkgs.nixlore.dev>
References: <39986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39986#issuecomment-415154597
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I think the llvm6 expressions might have diverged a bit.

```
output '/nix/store/a04j9abvhgbr59z379n89dcsqi1az8h9-stdenv-darwin' is not allowed to refer to the following paths:
     /nix/store/4ks1n2bvbvpr9gkds5fb65pggfk3m8k8-libxml2-2.9.8
```
