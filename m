From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic fix for macOS
Date: Tue, 11 Dec 2018 22:30:56 +0000
Message-ID: <51881.c446387768@nixpkgs.nixlore.dev>
In-Reply-To: <51881@nixpkgs.nixlore.dev>
References: <51881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51881#issuecomment-446387768
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No we build cctools for iOS. It's already broken because you removed the old cctools though, so this is fine for now.. (We'll have to upstream the TAPI stuff or just swap LLVM sources for Apple's LLVM fork for that.)
