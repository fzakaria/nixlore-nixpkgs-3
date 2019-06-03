From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Feature/qt clang integration
Date: Mon, 03 Jun 2019 17:41:53 +0000
Message-ID: <61348.c498355730@nixpkgs.nixlore.dev>
In-Reply-To: <61348@nixpkgs.nixlore.dev>
References: <61348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61348#issuecomment-498355730
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If just an `src` override to `clang` would be enough (try it!) I'd put it into a `let` in Qt Creator's expression. BTW do they have a customized version of LLVM too? I'd try to build just Clang fork first, using system LLVM.
