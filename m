From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] khal: 0.9.9 -> 0.9.10
Date: Sun, 14 Oct 2018 04:26:10 +0000
Message-ID: <48373.c429595586@nixpkgs.nixlore.dev>
In-Reply-To: <48373@nixpkgs.nixlore.dev>
References: <48373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48373#issuecomment-429595586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48373&attempt_id=c43da0df-9627-415b-a6ee-b3bc6efc2056)

Attempted: khal

Partial log (click to expand)
```

error: aborting due to previous error

error: Could not compile `vdirsyncer-rustext`.

To learn more, run the command again with --verbose.
builder for '/nix/store/qndb337fa2y6pfqicxndyyrmhbdc2jc0-vdirsyncer-0.17.0a3-native.drv' failed with exit code 101
cannot build derivation '/nix/store/bji6v52fz9yxmaj2dbm663bm03m9yf30-vdirsyncer-0.17.0a3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1s21iq23fs3ydw337w44l07i6r1m7hrm-khal-0.9.10.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1s21iq23fs3ydw337w44l07i6r1m7hrm-khal-0.9.10.drv' failed
```
