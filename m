From: "jethrokuan" <jethrokuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: New package
Date: Wed, 06 Mar 2019 02:58:46 +0000
Message-ID: <19020.c469948370@nixpkgs.nixlore.dev>
In-Reply-To: <19020@nixpkgs.nixlore.dev>
References: <19020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19020#issuecomment-469948370
X-GitHub-Login: jethrokuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The wrapper-script for clang-tidy does not set the `-system` and `-idirafter` compiler flags, which libtooling will need to locate the local system headers (like `iostream`). I found a working combination after looking into the clang wrapper-script and the `libc-flags.sh`, but I'm not sure what the full and generic set of flags is.

@marvin2k I know this is old, but mind sharing your solution? Still facing this issue now.w
