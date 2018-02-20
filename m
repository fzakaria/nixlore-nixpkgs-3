From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme-client: init at 0.1.6
Date: Tue, 20 Feb 2018 19:00:06 +0000
Message-ID: <33996.c367082140@nixpkgs.nixlore.dev>
In-Reply-To: <33996@nixpkgs.nixlore.dev>
References: <33996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33996#issuecomment-367082140
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33996&attempt_id=e76f7a60-5134-41a8-b1b4-288b0f0fbf44)

Partial log (click to expand)
```
mkdir -p /nix/store/ixwyiggdwjvmy288njmk5k0sw5fdpd96-acme-client-0.1.16/bin
install -m 0755 acme-client /nix/store/ixwyiggdwjvmy288njmk5k0sw5fdpd96-acme-client-0.1.16/bin
install -m 0644 acme-client.1 /nix/store/ixwyiggdwjvmy288njmk5k0sw5fdpd96-acme-client-0.1.16/man/man1
post-installation fixup
moving /nix/store/ixwyiggdwjvmy288njmk5k0sw5fdpd96-acme-client-0.1.16/man to /nix/store/ixwyiggdwjvmy288njmk5k0sw5fdpd96-acme-client-0.1.16/share/man
gzipping man pages under /nix/store/ixwyiggdwjvmy288njmk5k0sw5fdpd96-acme-client-0.1.16/share/man/
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ixwyiggdwjvmy288njmk5k0sw5fdpd96-acme-client-0.1.16/bin
patching script interpreter paths in /nix/store/ixwyiggdwjvmy288njmk5k0sw5fdpd96-acme-client-0.1.16
/nix/store/ixwyiggdwjvmy288njmk5k0sw5fdpd96-acme-client-0.1.16
```
