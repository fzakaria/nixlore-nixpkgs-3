From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mbedtls: cmake&ninja, threading, clean-up; hiawatha: options, Nix mbedtls
Date: Sat, 09 Jun 2018 17:29:03 +0000
Message-ID: <41722.c395985817@nixpkgs.nixlore.dev>
In-Reply-To: <41722@nixpkgs.nixlore.dev>
References: <41722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41722#issuecomment-395985817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41722&attempt_id=a8f08895-6914-44a7-b754-728a0b2d5358)

Attempted: mbedtls

Partial log (click to expand)
```
-- Installing: /nix/store/csyz7nid4zkf766z9djsxspx4b6cafnd-mbedtls-2.10.0/bin/req_app
-- Installing: /nix/store/csyz7nid4zkf766z9djsxspx4b6cafnd-mbedtls-2.10.0/bin/cert_req
-- Installing: /nix/store/csyz7nid4zkf766z9djsxspx4b6cafnd-mbedtls-2.10.0/bin/cert_write
-- Installing: /nix/store/csyz7nid4zkf766z9djsxspx4b6cafnd-mbedtls-2.10.0/bin/strerror
-- Installing: /nix/store/csyz7nid4zkf766z9djsxspx4b6cafnd-mbedtls-2.10.0/bin/pem2der
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/csyz7nid4zkf766z9djsxspx4b6cafnd-mbedtls-2.10.0/lib  /nix/store/csyz7nid4zkf766z9djsxspx4b6cafnd-mbedtls-2.10.0/bin
patching script interpreter paths in /nix/store/csyz7nid4zkf766z9djsxspx4b6cafnd-mbedtls-2.10.0
/nix/store/csyz7nid4zkf766z9djsxspx4b6cafnd-mbedtls-2.10.0
```
