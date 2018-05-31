From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] khal: 0.9.8 -> 0.9.9
Date: Thu, 31 May 2018 00:35:48 +0000
Message-ID: <41267.c393363599@nixpkgs.nixlore.dev>
In-Reply-To: <41267@nixpkgs.nixlore.dev>
References: <41267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41267#issuecomment-393363599
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41267&attempt_id=8beb4d8c-9ea3-4f33-9942-52a6fdb2f80d)

Attempted: khal

Partial log (click to expand)
```

error: aborting due to previous error

error: Could not compile `vdirsyncer_rustext`.

To learn more, run the command again with --verbose.
builder for '/nix/store/qj4vmh2psgcb8grdgx9nx0jgki51lz42-vdirsyncer-0.17.0a2-native.drv' failed with exit code 101
cannot build derivation '/nix/store/512hmjggm8nxnbyxihk01yiga9l2lixr-vdirsyncer-0.17.0a2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zqqgn88b1w4f026b6i5gli9j348rrnc6-khal-0.9.9.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zqqgn88b1w4f026b6i5gli9j348rrnc6-khal-0.9.9.drv' failed
```
