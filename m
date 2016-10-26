From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add libcxxStdenv attribute to recent llvm package sets
Date: Wed, 26 Oct 2016 14:00:50 +0000
Message-ID: <19859.c256356350@nixpkgs.nixlore.dev>
In-Reply-To: <19859@nixpkgs.nixlore.dev>
References: <19859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19859#issuecomment-256356350
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, sorry, so it's `libiconv if stdenv.isDarwin then libiconv else null;` right?
