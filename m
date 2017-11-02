From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Thu, 02 Nov 2017 20:24:33 +0000
Message-ID: <31150.c341547096@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-341547096
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd love documentation (at least hints?) on two things:

- How I can add documentation for this into the manual, if appropriate.

- This feature can allow us to maintain a "nix mirror" of crates.io. This would be useful because some crates depend on external libraries, and nix could provide an even better UX than cargo by including those automatically.

- On the same line, how useful would it be to have a tool called for instance "carnix", that could be used to build and run packages just like cargo, but by calling nix-build?
