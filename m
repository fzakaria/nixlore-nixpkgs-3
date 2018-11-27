From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [18.09] php: 7.2.10 -> 7.2.12, 7.1.22 -> 7.1.24 (CVE-2018-17082)
Date: Tue, 27 Nov 2018 23:45:44 +0000
Message-ID: <51092.c442262069@nixpkgs.nixlore.dev>
In-Reply-To: <51092@nixpkgs.nixlore.dev>
References: <51092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51092#issuecomment-442262069
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51092&attempt_id=ae32b5a9-c829-4dd5-be53-cd67f6d936c2)

Attempted: php71, php72

Partial log (click to expand)
```
/nix/store/6qmmmqcyzlbfpgj95abkawyj6984wr82-php-7.2.12/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/6qmmmqcyzlbfpgj95abkawyj6984wr82-php-7.2.12/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/6qmmmqcyzlbfpgj95abkawyj6984wr82-php-7.2.12...
moving /nix/store/6qmmmqcyzlbfpgj95abkawyj6984wr82-php-7.2.12/sbin/* to /nix/store/6qmmmqcyzlbfpgj95abkawyj6984wr82-php-7.2.12/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/ck1z94qq37d32n562a9m9xiy3ir3k989-php-7.2.12-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ck1z94qq37d32n562a9m9xiy3ir3k989-php-7.2.12-dev
checking for references to /build in /nix/store/ck1z94qq37d32n562a9m9xiy3ir3k989-php-7.2.12-dev...
/nix/store/hi8sw1zmvr2pw2k7h1xfama3jwm64ciz-php-7.1.24
/nix/store/6qmmmqcyzlbfpgj95abkawyj6984wr82-php-7.2.12
```
