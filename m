From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: clean up and fix on Darwin
Date: Mon, 22 Jan 2018 00:19:39 +0000
Message-ID: <34120.r90351046@nixpkgs.nixlore.dev>
In-Reply-To: <34120@nixpkgs.nixlore.dev>
References: <34120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34120#pullrequestreview-90351046
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: aarch64-linux

```
strip is /nix/store/jwz859pxqj7sl2dbwvmxkx68jp774izb-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fydv8f6gjhcdw9q7c25vca0ifydpa1xl-newsboat-2.10.2/bin
patching script interpreter paths in /nix/store/fydv8f6gjhcdw9q7c25vca0ifydpa1xl-newsboat-2.10.2
/nix/store/fydv8f6gjhcdw9q7c25vca0ifydpa1xl-newsboat-2.10.2/contrib/bookmark-delicious.sh: interpreter directive changed from "/bin/sh" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/sh"
/nix/store/fydv8f6gjhcdw9q7c25vca0ifydpa1xl-newsboat-2.10.2/contrib/bookmark-pinboard.sh: interpreter directive changed from "/bin/sh" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/sh"
/nix/store/fydv8f6gjhcdw9q7c25vca0ifydpa1xl-newsboat-2.10.2/contrib/bookmark-scuttle.sh: interpreter directive changed from "/bin/sh" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/sh"
/nix/store/fydv8f6gjhcdw9q7c25vca0ifydpa1xl-newsboat-2.10.2/contrib/getpocket.com/create-pocket-user-token.sh: interpreter directive changed from "/bin/sh" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/sh"
/nix/store/fydv8f6gjhcdw9q7c25vca0ifydpa1xl-newsboat-2.10.2/contrib/getpocket.com/send-to-pocket.sh: interpreter directive changed from "/bin/bash" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/fydv8f6gjhcdw9q7c25vca0ifydpa1xl-newsboat-2.10.2...
/nix/store/fydv8f6gjhcdw9q7c25vca0ifydpa1xl-newsboat-2.10.2
```
