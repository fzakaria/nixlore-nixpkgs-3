From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: teach about nix's include path
Date: Tue, 19 May 2020 22:57:14 +0000
Message-ID: <73345.c631130544@nixpkgs.nixlore.dev>
In-Reply-To: <73345@nixpkgs.nixlore.dev>
References: <73345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73345#issuecomment-631130544
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an alternative to @knedlsepp proposal: With https://github.com/NixOS/nixpkgs/pull/85189/files#diff-ae6d7fc8f1059168bd391972ef177c31R40 one could include the platforms native c++ headers. Don't know what the latest state of this is, but @Ericson2314 might know more.
