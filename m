From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.gnureadline: 6.3.3 -> 6.3.8
Date: Wed, 24 Oct 2018 15:50:19 +0000
Message-ID: <49032.c432714774@nixpkgs.nixlore.dev>
In-Reply-To: <49032@nixpkgs.nixlore.dev>
References: <49032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49032#issuecomment-432714774
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49032&attempt_id=0f02202d-a627-4abb-a5f0-cb564b6c8673)

Attempted: python36Packages.gnureadline

Partial log (click to expand)
```
building 'gnureadline' extension
clang -Wno-unused-result -Wsign-compare -Wunreachable-code -DNDEBUG -g -fwrapv -O3 -Wall -DHAVE_RL_APPEND_HISTORY -DHAVE_RL_CALLBACK -DHAVE_RL_CATCH_SIGNAL -DHAVE_RL_COMPLETION_APPEND_CHARACTER -DHAVE_RL_COMPLETION_DISPLAY_MATCHES_HOOK -DHAVE_RL_COMPLETION_MATCHES -DHAVE_RL_COMPLETION_SUPPRESS_APPEND -DHAVE_RL_PRE_INPUT_HOOK -I. -I/nix/store/0mha803yql9q7b6h93m8940z3sjbhiy8-python3-3.6.6/include/python3.6m -c Modules/3.x/readline.c -o build/temp.macosx-10.6-x86_64-3.6/Modules/3.x/readline.o
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
clang -bundle -undefined dynamic_lookup build/temp.macosx-10.6-x86_64-3.6/Modules/3.x/readline.o readline/libreadline.a readline/libhistory.a -L/nix/store/0mha803yql9q7b6h93m8940z3sjbhiy8-python3-3.6.6/lib -lncurses -o /private/tmp/nix-build-python3.6-gnureadline-6.3.8.drv-0/gnureadline-6.3.8/gnureadline.cpython-36m-darwin.so

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/70nh67yww5g70mmnkhgmayiccmhljh5i-python3.6-gnureadline-6.3.8
```
