From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul-ui: fix build
Date: Thu, 31 May 2018 07:34:06 +0000
Message-ID: <41268.c393437738@nixpkgs.nixlore.dev>
In-Reply-To: <41268@nixpkgs.nixlore.dev>
References: <41268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41268#issuecomment-393437738
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41268&attempt_id=2e99a490-6922-4392-9118-d6548df05843)

Attempted: consul-ui

Partial log (click to expand)
```
  adding: static/apple-touch-icon-60x60.png (stored 0%)
  adding: static/apple-touch-icon-144x144.png (deflated 0%)
  adding: static/mstile-70x70.png (deflated 0%)
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2d6l2936cr0xddv8y9lgy175dksgwb2v-consul-ui-0.9.3
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2d6l2936cr0xddv8y9lgy175dksgwb2v-consul-ui-0.9.3
checking for references to /build in /nix/store/2d6l2936cr0xddv8y9lgy175dksgwb2v-consul-ui-0.9.3...
/nix/store/2d6l2936cr0xddv8y9lgy175dksgwb2v-consul-ui-0.9.3
```
