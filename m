From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add "cmplayer" package and dependencies
Date: Thu, 18 Sep 2014 16:35:11 +0000
Message-ID: <4134.c56066174@nixpkgs.nixlore.dev>
In-Reply-To: <4134@nixpkgs.nixlore.dev>
References: <4134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4134#issuecomment-56066174
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
output path `/nix/store/b1chkppapm3ps2bgzs80j55qpcxlk3kc-f6de1c7537dc3a0b4c9d69a63653c9bb4af26948.patch' should have sha256 hash `09ss9bm9z29nqzvdw6a1wv572fl64af1qv55h0wicr6vp0v491h9', instead has `1jhd384cnyxw3rgcnwp5cqpqhb0nqiarcpxx58n5sjn548nhmify'
```

Also your `cmplayer` expression has trailing whitespace on `buildInputs` line.
