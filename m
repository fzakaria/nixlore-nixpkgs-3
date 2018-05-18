From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [NOMERGE] llvm: fix cross-compilation, alternative approach
Date: Fri, 18 May 2018 10:59:52 +0000
Message-ID: <40711.c390172580@nixpkgs.nixlore.dev>
In-Reply-To: <40711@nixpkgs.nixlore.dev>
References: <40711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40711#issuecomment-390172580
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be set because various cmake users will check for it, e.g https://github.com/alisw/clang/blob/master/CMakeLists.txt#L433 (and https://codesearch.debian.net/search?q=CMAKE_CROSSCOMPILING in general)
