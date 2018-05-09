From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero: fix daemon crash
Date: Wed, 09 May 2018 09:56:57 +0000
Message-ID: <40212.c387687722@nixpkgs.nixlore.dev>
In-Reply-To: <40212@nixpkgs.nixlore.dev>
References: <40212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40212#issuecomment-387687722
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40212&attempt_id=4c9a5d13-92ae-4f7c-ad53-2f9f4c43bd54)

Attempted: monero

Partial log (click to expand)
```
shrinking /nix/store/xyr14yd95l4vpi9f7x9il9cah3lsl67i-monero-0.12.0.0/bin/monero-blockchain-import
shrinking /nix/store/xyr14yd95l4vpi9f7x9il9cah3lsl67i-monero-0.12.0.0/bin/monerod
shrinking /nix/store/xyr14yd95l4vpi9f7x9il9cah3lsl67i-monero-0.12.0.0/bin/monero-gen-trusted-multisig
shrinking /nix/store/xyr14yd95l4vpi9f7x9il9cah3lsl67i-monero-0.12.0.0/bin/monero-wallet-cli
shrinking /nix/store/xyr14yd95l4vpi9f7x9il9cah3lsl67i-monero-0.12.0.0/bin/monero-wallet-rpc
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xyr14yd95l4vpi9f7x9il9cah3lsl67i-monero-0.12.0.0/lib  /nix/store/xyr14yd95l4vpi9f7x9il9cah3lsl67i-monero-0.12.0.0/bin
patching script interpreter paths in /nix/store/xyr14yd95l4vpi9f7x9il9cah3lsl67i-monero-0.12.0.0
checking for references to /build in /nix/store/xyr14yd95l4vpi9f7x9il9cah3lsl67i-monero-0.12.0.0...
/nix/store/xyr14yd95l4vpi9f7x9il9cah3lsl67i-monero-0.12.0.0
```
