From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: clean up and fix on Darwin
Date: Mon, 22 Jan 2018 10:32:22 +0000
Message-ID: <34120.r90426175@nixpkgs.nixlore.dev>
In-Reply-To: <34120@nixpkgs.nixlore.dev>
References: <34120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34120#pullrequestreview-90426175
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/784ldpngll0nrqb7lzazg315vav97854-newsboat-2.10.2/bin 
patching script interpreter paths in /nix/store/784ldpngll0nrqb7lzazg315vav97854-newsboat-2.10.2
/nix/store/784ldpngll0nrqb7lzazg315vav97854-newsboat-2.10.2/contrib/getpocket.com/create-pocket-user-token.sh: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
/nix/store/784ldpngll0nrqb7lzazg315vav97854-newsboat-2.10.2/contrib/getpocket.com/send-to-pocket.sh: interpreter directive changed from "/bin/bash" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash"
/nix/store/784ldpngll0nrqb7lzazg315vav97854-newsboat-2.10.2/contrib/bookmark-delicious.sh: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
/nix/store/784ldpngll0nrqb7lzazg315vav97854-newsboat-2.10.2/contrib/bookmark-scuttle.sh: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
/nix/store/784ldpngll0nrqb7lzazg315vav97854-newsboat-2.10.2/contrib/bookmark-pinboard.sh: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-newsboat-2.10.2.drv-0 in /nix/store/784ldpngll0nrqb7lzazg315vav97854-newsboat-2.10.2...
/nix/store/784ldpngll0nrqb7lzazg315vav97854-newsboat-2.10.2
```
