From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_gpu: init at 20190124
Date: Fri, 05 Jul 2019 01:36:56 +0000
Message-ID: <63608.c508602158@nixpkgs.nixlore.dev>
In-Reply-To: <63608@nixpkgs.nixlore.dev>
References: <63608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63608#issuecomment-508602158
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pmiddend How would I go about compiling the following file?
```
#include <SDL_gpu.h>
int main() { return 0; }
```
Presumably you have a `default.nix` file you use with `nix-shell`?
