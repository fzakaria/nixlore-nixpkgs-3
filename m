From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] darwin: don't include cf-private in framework dependencies
Date: Mon, 05 Nov 2018 20:14:12 +0000
Message-ID: <49768.c436019107@nixpkgs.nixlore.dev>
In-Reply-To: <49768@nixpkgs.nixlore.dev>
References: <49768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49768#issuecomment-436019107
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49768&attempt_id=4c8f395b-5adc-4f64-addb-48d07b3dabf1)

Attempted: SDL, SDL2, atomicparsley, vim

The following builds were skipped because they don't evaluate on aarch64-linux: contacts, pinentry_mac

Partial log (click to expand)
```

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


/nix/store/ldqanhma1j9i73vscxif35hzgq2lk9k6-SDL-1.2.15
/nix/store/1706f3s31i1m72xycjg4lnjvwh10l2a2-SDL2-2.0.8
/nix/store/7vih3zfzylrzb37zdb3i6f6sh6hypdjd-atomicparsley-0.9.6
/nix/store/004qkskyals3hc6yy6y6c6wvi0vxzvcb-vim-8.1.0490
```
