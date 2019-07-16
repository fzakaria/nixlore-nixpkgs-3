From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra can't evaluate nixos:trunk-combined
Date: Tue, 16 Jul 2019 18:54:21 +0000
Message-ID: <64929.c511941617@nixpkgs.nixlore.dev>
In-Reply-To: <64929@nixpkgs.nixlore.dev>
References: <64929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64929#issuecomment-511941617
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, it's been weeks since it started happening with regularity.

```
Too many heap sections: Increase MAXHINCR or MAX_HEAP_SECTS
```

I've been hapazardly requeuing the eval a bunch lately, due to that. It eventually finishes to eval, but seems like it's getting (anecdotally) harder for it to pass.
