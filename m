From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helmfile: 0.79.3 -> 0.85.0
Date: Mon, 16 Sep 2019 21:17:36 +0000
Message-ID: <68943.c531962055@nixpkgs.nixlore.dev>
In-Reply-To: <68943@nixpkgs.nixlore.dev>
References: <68943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68943#issuecomment-531962055
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a sha256 mismatch for `go-modules`:

```
hash mismatch in fixed-output derivation '/nix/store/n8rs0y7gdsk7856x9b7igagbfr98a83f-helmfile-0.85.0-go-modules':
  wanted: sha256:1gb28v7l6syyplfmamg2f8k096iwzglh2drh4djlx131cyxxwxa1
  got:    sha256:1npjm3rs32c1rwx8xb9s03jhd156da6p66hpaqccm7b6zxsm32nv
```

Should I also build with Go 1.13?
