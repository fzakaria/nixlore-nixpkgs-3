From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] praat: 6.0.40 -> 6.0.42
Date: Fri, 24 Aug 2018 07:15:49 +0000
Message-ID: <45545.c415673620@nixpkgs.nixlore.dev>
In-Reply-To: <45545@nixpkgs.nixlore.dev>
References: <45545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45545#issuecomment-415673620
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45545&attempt_id=0e9c89a7-75f7-4e8c-b572-ad74cfd9f961)

Attempted: praat

Partial log (click to expand)
```
Sound_extensions.cpp:819:10: warning: unused variable 'response_re' [-Wunused-variable]
   double response_re, response_im;
          ^~~~~~~~~~~
Sound_extensions.cpp:819:23: warning: unused variable 'response_im' [-Wunused-variable]
   double response_re, response_im;
                       ^~~~~~~~~~~
g++ -std=c++17 -DUNIX -Dlinux -DALSA -D_FILE_OFFSET_BITS=64 `pkg-config --cflags gtk+-2.0` -Werror=missing-prototypes -Werror=implicit -Wreturn-type -Wunused -Wunused-parameter -Wuninitialized -O1 -g1 -pthread -Wshadow -I ../kar -I ../melder -I ../LPC -I ../fon -I ../sys -I ../stat -I ../dwsys -I ../external/portaudio -I ../external/espeak -I ../EEG -I ../kar  -c -o Sound_to_MFCC.o Sound_to_MFCC.cpp
g++ -std=c++17 -DUNIX -Dlinux -DALSA -D_FILE_OFFSET_BITS=64 `pkg-config --cflags gtk+-2.0` -Werror=missing-prototypes -Werror=implicit -Wreturn-type -Wunused -Wunused-parameter -Wuninitialized -O1 -g1 -pthread -Wshadow -I ../kar -I ../melder -I ../LPC -I ../fon -I ../sys -I ../stat -I ../dwsys -I ../external/portaudio -I ../external/espeak -I ../EEG -I ../kar  -c -o Sounds_to_DTW.o Sounds_to_DTW.cpp
building of '/nix/store/2l3qq2qkpzks0l3y71bz5if7kiw87yi5-praat-6.0.42.drv' timed out after 3600 seconds
error: build of '/nix/store/2l3qq2qkpzks0l3y71bz5if7kiw87yi5-praat-6.0.42.drv' failed
```
