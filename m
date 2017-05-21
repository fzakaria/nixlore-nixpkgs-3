From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvm-4/clang-4: Build and install man pages
Date: Sun, 21 May 2017 10:54:29 +0000
Message-ID: <25921.c302929289@nixpkgs.nixlore.dev>
In-Reply-To: <25921@nixpkgs.nixlore.dev>
References: <25921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25921#issuecomment-302929289
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That should do it. I don't think it's possible not to reference the man output unless we change the cc-wrapper to also use multiple outputs.
