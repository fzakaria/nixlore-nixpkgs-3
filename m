From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbxml: move db62 to propagatedBuildInputs.
Date: Sat, 01 Sep 2018 13:59:18 +0000
Message-ID: <45878.c417861596@nixpkgs.nixlore.dev>
In-Reply-To: <45878@nixpkgs.nixlore.dev>
References: <45878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45878#issuecomment-417861596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45878&attempt_id=38e06fb2-efd2-496a-a079-4a2b184b4518)

Attempted: dbxml

Partial log (click to expand)
```
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 'include/dbxml/XmlTransaction.hpp' '/nix/store/rkdaflrinfd227xm4rgid61g009ycs8n-dbxml-6.1.4/include/dbxml/XmlTransaction.hpp'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 'include/dbxml/XmlUpdateContext.hpp' '/nix/store/rkdaflrinfd227xm4rgid61g009ycs8n-dbxml-6.1.4/include/dbxml/XmlUpdateContext.hpp'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 'include/dbxml/XmlValue.hpp' '/nix/store/rkdaflrinfd227xm4rgid61g009ycs8n-dbxml-6.1.4/include/dbxml/XmlValue.hpp'
test -z "" || /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/mkdir -p ""
make[1]: Leaving directory '/private/tmp/nix-build-dbxml-6.1.4.drv-0/dbxml-6.1.4/dbxml'
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rkdaflrinfd227xm4rgid61g009ycs8n-dbxml-6.1.4/lib  /nix/store/rkdaflrinfd227xm4rgid61g009ycs8n-dbxml-6.1.4/bin
patching script interpreter paths in /nix/store/rkdaflrinfd227xm4rgid61g009ycs8n-dbxml-6.1.4
/nix/store/rkdaflrinfd227xm4rgid61g009ycs8n-dbxml-6.1.4
```
