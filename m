From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.65.0 -> 7.65.1
Date: Mon, 10 Jun 2019 11:28:29 +0000
Message-ID: <62928.c500384090@nixpkgs.nixlore.dev>
In-Reply-To: <62928@nixpkgs.nixlore.dev>
References: <62928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62928#issuecomment-500384090
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval failure looks rather unrelated:

```
...
duplicate formal function argument 'fetchpatch' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/eval-2-shlevy.ewr1.nix.ci/pkgs/servers/pulseaudio/default.nix:1:26
...
```

So perhaps try again?
