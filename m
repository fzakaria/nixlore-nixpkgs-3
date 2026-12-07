From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowflake-cli: 3.33.0 -> 3.36.0
Date: Mon, 07 Dec 2026 20:20:14 +0000
Message-ID: <598869.c7494937207@nixpkgs.nixlore.dev>
In-Reply-To: <598869@nixpkgs.nixlore.dev>
References: <598869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598869#issuecomment-7494937207
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207202014._yNHyhHmFTcXYlXxMfIxVNnhUvxgs4x5rjl2RVweTBU@z>

Thanks for this PR!

I tested this on x86, ARM and Mac M5, and it's all good!

I don't really understand the Mac, but maybe the file system "remembers" the case sensitivity, and so the comment should say "case-insensitive", rather than "case-sensitive"?
