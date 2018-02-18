From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clojure doesn't list all dependencies on classpath
Date: Sun, 18 Feb 2018 23:05:48 +0000
Message-ID: <35136.c366556595@nixpkgs.nixlore.dev>
In-Reply-To: <35136@nixpkgs.nixlore.dev>
References: <35136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35136#issuecomment-366556595
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, the corresponding place in tools.deps 0.2.196, would also return the empty vector for a jar: https://github.com/clojure/tools.deps.alpha/blob/fef31343afb61bbd05885d09218578831f4b43f8/src/main/clojure/clojure/tools/deps/alpha/providers/local.clj#L28

weird
