From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic fix for macOS
Date: Tue, 11 Dec 2018 22:31:42 +0000
Message-ID: <51881.c446387980@nixpkgs.nixlore.dev>
In-Reply-To: <51881@nixpkgs.nixlore.dev>
References: <51881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51881#issuecomment-446387980
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also from those comments, it seems that the internal assembler still requires llvm the library, even if it doesn't require clang? I'm not sure removing that dependency is correct.
