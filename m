From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: fix build to use compatible boost version
Date: Sun, 24 Jun 2018 18:09:05 +0000
Message-ID: <42383.c399775672@nixpkgs.nixlore.dev>
In-Reply-To: <42383@nixpkgs.nixlore.dev>
References: <42383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42383#issuecomment-399775672
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
CMake Error at src/cpp/desktop/CMakeLists.txt:328 (qt5_use_modules):
  Unknown CMake command "qt5_use_modules".
```

Build error is unrelated to this PR, see https://hydra.nixos.org/build/76464044, and should be fixed first.
