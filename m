From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cargo build yields a sha256 mismatch
Date: Wed, 15 Jul 2015 22:42:45 +0000
Message-ID: <8566.c121769328@nixpkgs.nixlore.dev>
In-Reply-To: <8566@nixpkgs.nixlore.dev>
References: <8566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8566#issuecomment-121769328
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just got the same thing on nixos:

```
 97 41.2M   97 40.1M    0     0  3017k      0  0:00:14  0:00:13  0:00:01 3012koutput path ‘/nix/store/qmp7gabngcaqvndl5andafpvispi90mb-cargo-d814fcb’ should have r:sha256 hash ‘0sppd3x2cacmbnypcjip44amnh66lrrbwwzsbz8rqf3nq2ah496x’, instead has ‘1c9h5qiwfq0f7z9rpfkl23il4qlfm6bk97c78gk7ish6gsy9c1d7’
```

version `15.06pre64423.4e5e441 (Dingo)` attempting to upgrade to `nixos-15.06pre65267.6ad8fab`
