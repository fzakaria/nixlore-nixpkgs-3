From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang 3.8 retains runtime reference on the python that built it
Date: Sun, 24 Jun 2018 04:08:50 +0000
Message-ID: <17789.c399727453@nixpkgs.nixlore.dev>
In-Reply-To: <17789@nixpkgs.nixlore.dev>
References: <17789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17789#issuecomment-399727453
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe so! I just built clang_38 (source of this issue) and clang_6 and don't see python in the closure of the default output of either.  And I recall we have 'python' outputs ---err I just double-checked and yep `clang_38.cc.python` is a thing, for example.

Thanks for asking, closing since this seems resolved for the above reasons.
