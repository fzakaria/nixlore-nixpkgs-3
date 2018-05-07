From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrgcc: 7.3.0 -> 8.1.0
Date: Mon, 07 May 2018 15:40:27 +0000
Message-ID: <40120.c387106686@nixpkgs.nixlore.dev>
In-Reply-To: <40120@nixpkgs.nixlore.dev>
References: <40120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40120#issuecomment-387106686
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40120&attempt_id=f4b46cb4-52f7-4211-841a-aed3aeaac9cc)

Attempted: avrgcc

Partial log (click to expand)
```
    m_allocator.remove (object);
                ^
../../gcc/df-problems.c:2288:26: note: in instantiation of member function 'object_allocator<df_link>::remove' requested here
          df_chain->block_pool->remove (chain);
                                ^
clang-5.0: warning: treating 'c' input as 'c++' when in C++ mode, this behavior is deprecated [-Wdeprecated]
In file included from ../../gcc/dfp.c:22:
In file included from ../../gcc/coretypes.h:417:
building of '/nix/store/bkayiihvz5x2wiy1z1fzm0zarsmp695k-avr-gcc-8.1.0.drv' timed out after 1800 seconds
error: build of '/nix/store/bkayiihvz5x2wiy1z1fzm0zarsmp695k-avr-gcc-8.1.0.drv' failed
```
