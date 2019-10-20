From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: 3.1.0 -> 3.3.1
Date: Sun, 20 Oct 2019 20:16:55 +0000
Message-ID: <71453.c544288379@nixpkgs.nixlore.dev>
In-Reply-To: <71453@nixpkgs.nixlore.dev>
References: <71453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71453#issuecomment-544288379
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still have this problem on my machine though :/

```
hash mismatch in fixed-output derivation '/nix/store/v3nvgm6v60k789r9z3ca3yfq3lygf005-kustomize-3.3.1-go-modules':
  wanted: sha256:1jyfj5x09cx8l3hgxgl3v2lvvzwfzx87dxcmpp3r7nnhicyl5slb
  got:    sha256:0vhifkw8cv99729n3xi0xwn070bwaw6hfndzdhj9g0zd0yn6a1ah
```

But I don't understand how this new gomod stuff works at all.
