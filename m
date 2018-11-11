From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: enable odbcSupport by default
Date: Sun, 11 Nov 2018 01:01:23 +0000
Message-ID: <49975.c437634602@nixpkgs.nixlore.dev>
In-Reply-To: <49975@nixpkgs.nixlore.dev>
References: <49975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49975#issuecomment-437634602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49975&attempt_id=a7ce9a9d-b3ed-4565-a347-01c115ce0ec9)

Attempted: freetds

Partial log (click to expand)
```
fi
make[2]: Leaving directory '/private/tmp/nix-build-freetds-1.00.94.drv-0/freetds-1.00.94'
make[1]: Leaving directory '/private/tmp/nix-build-freetds-1.00.94.drv-0/freetds-1.00.94'
post-installation fixup
gzipping man pages under /nix/store/q3qhh832a16j7ya0v37mcixcxsiqi05f-freetds-1.00.94/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/q3qhh832a16j7ya0v37mcixcxsiqi05f-freetds-1.00.94/lib  /nix/store/q3qhh832a16j7ya0v37mcixcxsiqi05f-freetds-1.00.94/bin
patching script interpreter paths in /nix/store/q3qhh832a16j7ya0v37mcixcxsiqi05f-freetds-1.00.94
/nix/store/q3qhh832a16j7ya0v37mcixcxsiqi05f-freetds-1.00.94/bin/osql: interpreter directive changed from " /bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/q3qhh832a16j7ya0v37mcixcxsiqi05f-freetds-1.00.94
```
