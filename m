From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problems compiling with GHC API
Date: Wed, 02 Dec 2015 10:22:12 +0000
Message-ID: <11400.c161249347@nixpkgs.nixlore.dev>
In-Reply-To: <11400@nixpkgs.nixlore.dev>
References: <11400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11400#issuecomment-161249347
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One difference is that the GHC-API version links against
`-lHSbase-4.8.1.0-GDytRqRVSUX7zckgKqJjgw-ghc7.10.2`
while vanilla ghc only links against `-lHSbase-4.8.1.0-GDytRqRVSUX7zckgKqJjgw` (note the missing `-ghc7.10.2`)
