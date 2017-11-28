From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Tue, 28 Nov 2017 13:06:39 +0000
Message-ID: <31150.c347517762@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-347517762
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried this on http://github.com/grahamc/ofborg and end up with carnix taking 100% CPU for several minutes with no output, and strace indicating nothing special, when running `$ carnix ./Cargo.lock`.

See: https://github.com/grahamc/ofborg/commit/3c6e9142f848cea97a29176736398e709baa93e4
