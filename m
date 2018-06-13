From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: add static output
Date: Wed, 13 Jun 2018 07:56:52 +0000
Message-ID: <41915.c396848978@nixpkgs.nixlore.dev>
In-Reply-To: <41915@nixpkgs.nixlore.dev>
References: <41915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41915#issuecomment-396848978
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41915&attempt_id=35a5e115-41a5-4b0d-a777-35d36b04af76)

Attempted: libxml2.static

Partial log (click to expand)
```
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m69hvqzz4jqrqa2d5xawrl45mm73ph38-libxml2-2.9.8-py/lib
patching script interpreter paths in /nix/store/m69hvqzz4jqrqa2d5xawrl45mm73ph38-libxml2-2.9.8-py
checking for references to /build in /nix/store/m69hvqzz4jqrqa2d5xawrl45mm73ph38-libxml2-2.9.8-py...
Moving /nix/store/ydq664x5qj6ivg8lbnd0zw60ay4sg4rg-libxml2-2.9.8-bin/bin/xml2-config to /nix/store/vmw08nhs1y5g7612dfyd7wcr9j17cvlk-libxml2-2.9.8-dev/bin/xml2-config
rmdir: failed to remove '/nix/store/ydq664x5qj6ivg8lbnd0zw60ay4sg4rg-libxml2-2.9.8-bin/bin': Directory not empty
Moving /nix/store/3ma1b5pbiyvrdl11rdi35sa65716yr9f-libxml2-2.9.8/lib/xml2Conf.sh to /nix/store/vmw08nhs1y5g7612dfyd7wcr9j17cvlk-libxml2-2.9.8-dev/lib/xml2Conf.sh
rmdir: failed to remove '/nix/store/3ma1b5pbiyvrdl11rdi35sa65716yr9f-libxml2-2.9.8/lib': Directory not empty
Moving /nix/store/g9nv776rfqsb30yjsc1zagncqq43dfpl-libxml2-2.9.8-man/share/man/man1 to /nix/store/ydq664x5qj6ivg8lbnd0zw60ay4sg4rg-libxml2-2.9.8-bin/share/man/man1
rmdir: failed to remove '/nix/store/g9nv776rfqsb30yjsc1zagncqq43dfpl-libxml2-2.9.8-man/share/man': Directory not empty
```
