From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No llvm_9 nor llvm_10 available via nix-env ?
Date: Tue, 25 Feb 2020 16:42:13 +0000
Message-ID: <81032.c590953203@nixpkgs.nixlore.dev>
In-Reply-To: <81032@nixpkgs.nixlore.dev>
References: <81032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81032#issuecomment-590953203
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-env -iA llvm_9 -f channel:nixpkgs-unstable
unpacking 'https://nixos.org/channels/nixpkgs-unstable/nixexprs.tar.xz'...
installing 'llvm-9.0.1'
```
`llvm_10` should be available after f111c6f9cebacc0201f59c25d6be0683014a3935 lands on the channel
