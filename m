From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] avro-c: init at 1.8.2
Date: Mon, 26 Feb 2018 22:30:55 +0000
Message-ID: <35658.c368674395@nixpkgs.nixlore.dev>
In-Reply-To: <35658@nixpkgs.nixlore.dev>
References: <35658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35658#issuecomment-368674395
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35658&attempt_id=6935d295-6137-466a-b365-929ff735ba75)

Partial log (click to expand)
```
-- Installing: /nix/store/q3mq5wq00bzzinwxj9wz9rjmq10iwlks-avro-c-1.8.2/lib/pkgconfig/avro-c.pc
-- Installing: /nix/store/q3mq5wq00bzzinwxj9wz9rjmq10iwlks-avro-c-1.8.2/bin/avrocat
-- Installing: /nix/store/q3mq5wq00bzzinwxj9wz9rjmq10iwlks-avro-c-1.8.2/bin/avroappend
-- Installing: /nix/store/q3mq5wq00bzzinwxj9wz9rjmq10iwlks-avro-c-1.8.2/bin/avropipe
-- Installing: /nix/store/q3mq5wq00bzzinwxj9wz9rjmq10iwlks-avro-c-1.8.2/bin/avromod
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/q3mq5wq00bzzinwxj9wz9rjmq10iwlks-avro-c-1.8.2/lib  /nix/store/q3mq5wq00bzzinwxj9wz9rjmq10iwlks-avro-c-1.8.2/bin
patching script interpreter paths in /nix/store/q3mq5wq00bzzinwxj9wz9rjmq10iwlks-avro-c-1.8.2
/nix/store/q3mq5wq00bzzinwxj9wz9rjmq10iwlks-avro-c-1.8.2
```
