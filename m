From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 7.2.4 -> 7.2.5
Date: Thu, 26 Apr 2018 07:12:32 +0000
Message-ID: <39528.c384537132@nixpkgs.nixlore.dev>
In-Reply-To: <39528@nixpkgs.nixlore.dev>
References: <39528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39528#issuecomment-384537132
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39528&attempt_id=7307ad08-3aaa-4b46-8c2f-e2e63fa89989)

Attempted: php72

Partial log (click to expand)
```
/nix/store/h1kgkbxz92s9j1laxhph8a63pxxfjvq1-php-7.2.5/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/h1kgkbxz92s9j1laxhph8a63pxxfjvq1-php-7.2.5/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/h1kgkbxz92s9j1laxhph8a63pxxfjvq1-php-7.2.5/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/h1kgkbxz92s9j1laxhph8a63pxxfjvq1-php-7.2.5...
moving /nix/store/h1kgkbxz92s9j1laxhph8a63pxxfjvq1-php-7.2.5/sbin/* to /nix/store/h1kgkbxz92s9j1laxhph8a63pxxfjvq1-php-7.2.5/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/s3x6ky7k00ag4yp0f6y6xy4j015a170q-php-7.2.5-dev
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/s3x6ky7k00ag4yp0f6y6xy4j015a170q-php-7.2.5-dev
checking for references to /build in /nix/store/s3x6ky7k00ag4yp0f6y6xy4j015a170q-php-7.2.5-dev...
/nix/store/h1kgkbxz92s9j1laxhph8a63pxxfjvq1-php-7.2.5
```
