From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul-ui: fix build
Date: Thu, 31 May 2018 07:34:11 +0000
Message-ID: <41268.c393437767@nixpkgs.nixlore.dev>
In-Reply-To: <41268@nixpkgs.nixlore.dev>
References: <41268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41268#issuecomment-393437767
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41268&attempt_id=3858bf49-fd11-4271-9139-3c8f395d6069)

Attempted: consul-ui

Partial log (click to expand)
```
  adding: static/android-chrome-192x192.png (deflated 1%)
  adding: static/base.css (deflated 89%)
  adding: static/application.min.js (deflated 76%)
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2jkljz1idj7vs7irwhl9c51a5gn8bp15-consul-ui-0.9.3
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2jkljz1idj7vs7irwhl9c51a5gn8bp15-consul-ui-0.9.3
checking for references to /build in /nix/store/2jkljz1idj7vs7irwhl9c51a5gn8bp15-consul-ui-0.9.3...
/nix/store/2jkljz1idj7vs7irwhl9c51a5gn8bp15-consul-ui-0.9.3
```
