From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.Imager: init at 1.006
Date: Wed, 21 Nov 2018 01:40:31 +0000
Message-ID: <50620.c440496689@nixpkgs.nixlore.dev>
In-Reply-To: <50620@nixpkgs.nixlore.dev>
References: <50620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50620#issuecomment-440496689
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50620&attempt_id=4891fb62-f8d4-4f08-8ece-37d48c2f1357)

Attempted: perlPackages.Imager

Partial log (click to expand)
```
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7qyfdpgm1kw2savx7y4f0md7ggllp9hj-perl5.28.0-Imager-1.006/lib
patching script interpreter paths in /nix/store/7qyfdpgm1kw2savx7y4f0md7ggllp9hj-perl5.28.0-Imager-1.006
checking for references to /build in /nix/store/7qyfdpgm1kw2savx7y4f0md7ggllp9hj-perl5.28.0-Imager-1.006...
shrinking RPATHs of ELF executables and libraries in /nix/store/c9j2247vycbs75f580qjmqpfimspn4yc-perl5.28.0-Imager-1.006-devdoc
gzipping man pages under /nix/store/c9j2247vycbs75f580qjmqpfimspn4yc-perl5.28.0-Imager-1.006-devdoc/share/man/
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/c9j2247vycbs75f580qjmqpfimspn4yc-perl5.28.0-Imager-1.006-devdoc
checking for references to /build in /nix/store/c9j2247vycbs75f580qjmqpfimspn4yc-perl5.28.0-Imager-1.006-devdoc...
/nix/store/7qyfdpgm1kw2savx7y4f0md7ggllp9hj-perl5.28.0-Imager-1.006
```
