From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clojure: 1.8.0 -> 1.9.0.273, new tools!
Date: Fri, 15 Dec 2017 18:52:30 +0000
Message-ID: <32695.c352083232@nixpkgs.nixlore.dev>
In-Reply-To: <32695@nixpkgs.nixlore.dev>
References: <32695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32695#issuecomment-352083232
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej Done, check it out. It does not build actual Clojure from source, because it's only a dependency of `clojure-tools` (which is what is packaged here), but it does build `clojure-tools` from source.

Even if we do build Clojure from source, new tooling fetches all project dependencies from Maven at runtime, which includes Clojure.
