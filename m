From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrayfire-ml: init at 0.1.0
Date: Wed, 01 Jan 2020 14:17:39 +0000
Message-ID: <71513.c570056869@nixpkgs.nixlore.dev>
In-Reply-To: <71513@nixpkgs.nixlore.dev>
References: <71513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71513#issuecomment-570056869
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting this error now:
```
[1/6/9 built, 89 copied (821.1/821.4 MiB), 179.4 MiB DL] building arrayfire-3. [1/6/9 built, 89 copied (821.1/821.4 MiB), 179.4 MiB DL] building arrayfire-3. builder for '/nix/store/jq7cf2x27vd2a8w916jkbzdxjr1xj7by-arrayfire-ml-0.1.0.drv' failed with exit code 1; last 10 log lines:
  /build/source/examples/autograd.cpp:60:12: warning: format '%s' expects a matching 'char*' argument [-Wformat=]
       printf("%s:%d No Gradient check Failed\n");
              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  /build/source/examples/autograd.cpp:60:12: warning: format '%d' expects a matching 'int' argument [-Wformat=]
  [ 93%] Linking CXX executable xor
  [ 93%] Built target xor
  [100%] Linking CXX executable autograd
  [100%] Built target autograd
  installing
  cp: cannot stat 'include/': No such file or directory
cannot build derivation '/nix/store/w8mnr02l6frvf1dzixmr8r3yil2ab2k5-env.drv': 1 dependencies couldn't be built
```
