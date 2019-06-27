From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't build clippy for rust development
Date: Thu, 27 Jun 2019 20:35:06 +0000
Message-ID: <63852.c506500950@nixpkgs.nixlore.dev>
In-Reply-To: <63852@nixpkgs.nixlore.dev>
References: <63852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63852#issuecomment-506500950
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, clippy should go with mozilla overlay, if a particular version has it (you can check [there](https://rust-lang.github.io/rustup-components-history/))

```
> which cargo-clippy
/nix/store/q1qh2rdww92abl63hblsgcm2nqd0y6x0-rust-1.35.0-2019-05-20-3c235d560/bin/cargo-clippy
```

Not sure what's wrong with `carnix`
