From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Clang link time optimization for darwin
Date: Sat, 03 Oct 2020 20:24:30 +0000
Message-ID: <19312.c703160408@nixpkgs.nixlore.dev>
In-Reply-To: <19312@nixpkgs.nixlore.dev>
References: <19312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19312#issuecomment-703160408
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a different PR (#46730), now merged, which claims to make LTO work on Darwin. There is even a comment pinging the original author of this PR. This suggests, that it's a replacement of this PR. But now, two years later, LTO is broken again and has been for at least one and a half years, see for example the workaround in #56740.
