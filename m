From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't load .so/.DLL for: /nix/store .... GLIBC_PRIVATE not defined in file libc.so.6 with link time reference)
Date: Tue, 21 Nov 2017 10:52:51 +0000
Message-ID: <31846.c345990055@nixpkgs.nixlore.dev>
In-Reply-To: <31846@nixpkgs.nixlore.dev>
References: <31846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31846#issuecomment-345990055
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tanzeelrana could you do:

```
git clone https://github.com/NixOS/nixpkgs.git
cd nixpkgs
nix-build -A haskellPackages..aeson --check
```

and see if it builds?
