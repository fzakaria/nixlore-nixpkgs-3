From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten: 1.38.28 -> 1.39.1
Date: Tue, 07 Jul 2020 14:14:46 +0000
Message-ID: <75849.c654893221@nixpkgs.nixlore.dev>
In-Reply-To: <75849@nixpkgs.nixlore.dev>
References: <75849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75849#issuecomment-654893221
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.39.0 deprecates the emscripten-fastcomp LLVM fork, replacing it with upstream LLVM master. 10.0.0 is too old and won't work.
