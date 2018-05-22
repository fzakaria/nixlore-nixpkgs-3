From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] db dependees: fix regression from introducing multiple outputs
Date: Tue, 22 May 2018 01:50:46 +0000
Message-ID: <40906.c390837375@nixpkgs.nixlore.dev>
In-Reply-To: <40906@nixpkgs.nixlore.dev>
References: <40906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40906#issuecomment-390837375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40906&attempt_id=5df00f60-e9d5-4a3f-b72b-135428755b6d)

Attempted: apacheHttpd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/xspj8qvf2h3pr59kkyd03zv61884klvz-apache-httpd-2.4.33-man
gzipping man pages under /nix/store/xspj8qvf2h3pr59kkyd03zv61884klvz-apache-httpd-2.4.33-man/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xspj8qvf2h3pr59kkyd03zv61884klvz-apache-httpd-2.4.33-man
checking for references to /build in /nix/store/xspj8qvf2h3pr59kkyd03zv61884klvz-apache-httpd-2.4.33-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/07xj3aqibn6bcap8jh0rmkv1h7lmii83-apache-httpd-2.4.33-doc
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/07xj3aqibn6bcap8jh0rmkv1h7lmii83-apache-httpd-2.4.33-doc
checking for references to /build in /nix/store/07xj3aqibn6bcap8jh0rmkv1h7lmii83-apache-httpd-2.4.33-doc...
/nix/store/m86vnapagdr4x5n161157rf9lrix837x-apache-httpd-2.4.33
```
