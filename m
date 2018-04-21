From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano-wallet: init at 12.1
Date: Sat, 21 Apr 2018 17:05:10 +0000
Message-ID: <39295.c383313068@nixpkgs.nixlore.dev>
In-Reply-To: <39295@nixpkgs.nixlore.dev>
References: <39295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39295#issuecomment-383313068
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes! That was it! So that is solved. Now I'm getting the following error:

```
CMake Error at CMakeLists.txt:356 (qt5_add_resources):
  Unknown CMake command "qt5_add_resources".


-- Configuring incomplete, errors occurred!
See also "/build/source/build/CMakeFiles/CMakeOutput.log".
See also "/build/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/2z1c5w329c9x0n31q6z882af86cw9r7j-nano-wallet-12.1.drv' failed with exit code 1
error: build of '/nix/store/2z1c5w329c9x0n31q6z882af86cw9r7j-nano-wallet-12.1.drv' failed
```

Gotta see how to add those Qt5 resources some other day. Any pointers are appreciated, because I have no idea at the moment but will of course dig into it.
