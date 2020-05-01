From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radare2 with Ghidra
Date: Fri, 01 May 2020 09:31:14 +0000
Message-ID: <86448.c622318871@nixpkgs.nixlore.dev>
In-Reply-To: <86448@nixpkgs.nixlore.dev>
References: <86448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86448#issuecomment-622318871
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
CMake Error: CMake was unable to find a build program corresponding to "Unix Makefiles".  CMAKE_MAKE_PROGRAM is not set.  You probably need to select a different build tool.
CMake Error: CMAKE_C_COMPILER not set, after EnableLanguage
CMake Error: CMAKE_CXX_COMPILER not set, after EnableLanguage
-- Configuring incomplete, errors occurred!
```

All right, maybe it's possible to install with `nix-shell`. But it's inconvenient and breakage-prone.
