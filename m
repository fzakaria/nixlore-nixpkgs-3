From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgrey: 1.36 -> 1.37
Date: Wed, 28 Feb 2018 12:43:16 +0000
Message-ID: <35972.c369227998@nixpkgs.nixlore.dev>
In-Reply-To: <35972@nixpkgs.nixlore.dev>
References: <35972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35972#issuecomment-369227998
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35972&attempt_id=c4870e2a-99de-4baf-9f61-e859bc0d713b)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/mnwdrf9g8n9mk7jby4kbjwmdqmwnrbfj-perl-NetAddr-IP-4.079/lib
patching script interpreter paths in /nix/store/mnwdrf9g8n9mk7jby4kbjwmdqmwnrbfj-perl-NetAddr-IP-4.079
checking for references to /build in /nix/store/mnwdrf9g8n9mk7jby4kbjwmdqmwnrbfj-perl-NetAddr-IP-4.079...
shrinking RPATHs of ELF executables and libraries in /nix/store/8in5m03bi1j5wms4b63hvv9z5bikq9ai-perl-NetAddr-IP-4.079-devdoc
gzipping man pages under /nix/store/8in5m03bi1j5wms4b63hvv9z5bikq9ai-perl-NetAddr-IP-4.079-devdoc/share/man/
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/8in5m03bi1j5wms4b63hvv9z5bikq9ai-perl-NetAddr-IP-4.079-devdoc
checking for references to /build in /nix/store/8in5m03bi1j5wms4b63hvv9z5bikq9ai-perl-NetAddr-IP-4.079-devdoc...
building '/nix/store/6x6skdafc1zr8300rb8hpm5h5hmbym44-postgrey-1.37.drv'...
/nix/store/rjcj4dpilg675pa97h8wcxhl47nhdk3r-postgrey-1.37
```
