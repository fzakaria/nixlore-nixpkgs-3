From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.bcc: use llvm 7.x
Date: Tue, 14 May 2019 19:40:33 +0000
Message-ID: <61474.c492380638@nixpkgs.nixlore.dev>
In-Reply-To: <61474@nixpkgs.nixlore.dev>
References: <61474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61474#issuecomment-492380638
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't llvmPackages_7 already the default?

```
a@link> nix-build --no-link -QA llvmPackages.llvm
/nix/store/0ylrvcslbf95qj9j889i84rkr6xc4sza-llvm-7.1.0
```

Or is it not the default on aarch64 yet?
