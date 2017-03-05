From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add docFn to lib, to automatically generate documentation for lib functions
Date: Sun, 05 Mar 2017 01:01:18 +0000
Message-ID: <23505.c284196774@nixpkgs.nixlore.dev>
In-Reply-To: <23505@nixpkgs.nixlore.dev>
References: <23505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23505#issuecomment-284196774
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting! I use a similar approach to document [styx](https://github.com/styx-static/styx/tree/master/src/lib) functions and templates.
I didn't benchmark but this didn't seem to impact performance much, but as nixpkgs is much larger and complex, it might be of real impact.
This can also be pushed one step further to generate [tests](https://github.com/styx-static/styx/blob/master/tests/lib.nix) from examples.

PS: Example of generated function docs with examples and arguments [here](https://styx-static.github.io/styx-site/documentation/library.html).
