From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvm-4/clang-4: Build and install man pages
Date: Thu, 01 Jun 2017 18:08:08 +0000
Message-ID: <25921.c305573936@nixpkgs.nixlore.dev>
In-Reply-To: <25921@nixpkgs.nixlore.dev>
References: <25921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25921#issuecomment-305573936
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Size isn't the main reason why I suggested it. I think installing compilers in the system/user profile is a bad idea because it makes `nix-shell -A` unreliable. This makes it straightforward to only install the manpages without having to resort to buildEnv with `pathsToLink` or something.
