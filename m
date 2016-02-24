From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc5: add libgccjit language
Date: Wed, 24 Feb 2016 16:53:28 +0000
Message-ID: <13400.c188350816@nixpkgs.nixlore.dev>
In-Reply-To: <13400@nixpkgs.nixlore.dev>
References: <13400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13400#issuecomment-188350816
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy yes. Today, I built one config with JIT and one without, to be able to diff files. Now, I'm doing a test build with multiple outputs. One caveat: lang-jit needs `--enable-host-shared`, which is supposed to yield a slightly slower compiler: https://gcc.gnu.org/install/configure.html
