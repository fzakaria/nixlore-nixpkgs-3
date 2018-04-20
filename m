From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acpid: 2.0.28 -> 2.0.29
Date: Fri, 20 Apr 2018 18:31:15 +0000
Message-ID: <39270.c383183917@nixpkgs.nixlore.dev>
In-Reply-To: <39270@nixpkgs.nixlore.dev>
References: <39270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39270#issuecomment-383183917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39270&attempt_id=e630b48b-db1b-4c36-99b4-b8663d2f6bd5)

Attempted: acpid

Partial log (click to expand)
```
shrinking /nix/store/n1v667xckwc31fr4iwnnh5ymfkd18zw1-acpid-2.0.29/bin/acpi_listen
shrinking /nix/store/n1v667xckwc31fr4iwnnh5ymfkd18zw1-acpid-2.0.29/sbin/acpid
shrinking /nix/store/n1v667xckwc31fr4iwnnh5ymfkd18zw1-acpid-2.0.29/sbin/kacpimon
gzipping man pages under /nix/store/n1v667xckwc31fr4iwnnh5ymfkd18zw1-acpid-2.0.29/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n1v667xckwc31fr4iwnnh5ymfkd18zw1-acpid-2.0.29/bin  /nix/store/n1v667xckwc31fr4iwnnh5ymfkd18zw1-acpid-2.0.29/sbin
patching script interpreter paths in /nix/store/n1v667xckwc31fr4iwnnh5ymfkd18zw1-acpid-2.0.29
checking for references to /build in /nix/store/n1v667xckwc31fr4iwnnh5ymfkd18zw1-acpid-2.0.29...
moving /nix/store/n1v667xckwc31fr4iwnnh5ymfkd18zw1-acpid-2.0.29/sbin/* to /nix/store/n1v667xckwc31fr4iwnnh5ymfkd18zw1-acpid-2.0.29/bin
/nix/store/n1v667xckwc31fr4iwnnh5ymfkd18zw1-acpid-2.0.29
```
