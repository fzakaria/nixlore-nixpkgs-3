From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.gnureadline: 6.3.3 -> 6.3.8
Date: Wed, 24 Oct 2018 15:49:24 +0000
Message-ID: <49032.c432714395@nixpkgs.nixlore.dev>
In-Reply-To: <49032@nixpkgs.nixlore.dev>
References: <49032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49032#issuecomment-432714395
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49032&attempt_id=a04ed88e-d6fe-473d-ac6a-f5dfdd83cb86)

Attempted: python36Packages.gnureadline

Partial log (click to expand)
```
running build_ext
building 'gnureadline' extension
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -DHAVE_RL_APPEND_HISTORY -DHAVE_RL_CALLBACK -DHAVE_RL_CATCH_SIGNAL -DHAVE_RL_COMPLETION_APPEND_CHARACTER -DHAVE_RL_COMPLETION_DISPLAY_MATCHES_HOOK -DHAVE_RL_COMPLETION_MATCHES -DHAVE_RL_COMPLETION_SUPPRESS_APPEND -DHAVE_RL_PRE_INPUT_HOOK -I. -I/nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/include/python3.6m -c Modules/3.x/readline.c -o build/temp.linux-aarch64-3.6/Modules/3.x/readline.o
gcc -pthread -shared build/temp.linux-aarch64-3.6/Modules/3.x/readline.o readline/libreadline.a readline/libhistory.a -L/nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/lib -lncurses -lpython3.6m -o /build/gnureadline-6.3.8/gnureadline.cpython-36m-aarch64-linux-gnu.so

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/cxr4rxrf5fpnbxx0qv4v0c5nv9w5s4a1-python3.6-gnureadline-6.3.8
```
