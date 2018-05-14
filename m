From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] accountsservice: 0.6.47 -> 0.6.49
Date: Mon, 14 May 2018 13:01:51 +0000
Message-ID: <40500.c388808285@nixpkgs.nixlore.dev>
In-Reply-To: <40500@nixpkgs.nixlore.dev>
References: <40500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40500#issuecomment-388808285
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40500&attempt_id=aad1d358-d712-45e5-aef4-f360e8023c95)

Attempted: accountsservice

Partial log (click to expand)
```
Removing /nix/store/b4jrpam8ir544lsk9syyrscq0a8m9h5d-accountsservice-0.6.49/share/gtk-doc
rmdir: failed to remove '/nix/store/b4jrpam8ir544lsk9syyrscq0a8m9h5d-accountsservice-0.6.49/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/b4jrpam8ir544lsk9syyrscq0a8m9h5d-accountsservice-0.6.49
shrinking /nix/store/b4jrpam8ir544lsk9syyrscq0a8m9h5d-accountsservice-0.6.49/lib/libaccountsservice.so.0.0.0
shrinking /nix/store/b4jrpam8ir544lsk9syyrscq0a8m9h5d-accountsservice-0.6.49/libexec/.accounts-daemon-wrapped
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b4jrpam8ir544lsk9syyrscq0a8m9h5d-accountsservice-0.6.49/lib  /nix/store/b4jrpam8ir544lsk9syyrscq0a8m9h5d-accountsservice-0.6.49/libexec
patching script interpreter paths in /nix/store/b4jrpam8ir544lsk9syyrscq0a8m9h5d-accountsservice-0.6.49
checking for references to /build in /nix/store/b4jrpam8ir544lsk9syyrscq0a8m9h5d-accountsservice-0.6.49...
/nix/store/b4jrpam8ir544lsk9syyrscq0a8m9h5d-accountsservice-0.6.49
```
