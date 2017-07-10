From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/types.nix: add intBetween
Date: Mon, 10 Jul 2017 11:44:07 +0000
Message-ID: <27239.c314082089@nixpkgs.nixlore.dev>
In-Reply-To: <27239@nixpkgs.nixlore.dev>
References: <27239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27239#issuecomment-314082089
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m thinking about maybe having `types.ints.<subtype>` to bundle all of these.
```
ints = rec {
  between = …
  uint16 = between 0 65535
  …
};
```
