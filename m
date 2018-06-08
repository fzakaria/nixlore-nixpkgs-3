From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngspice: 27 -> 28
Date: Fri, 08 Jun 2018 09:59:48 +0000
Message-ID: <41668.c395713573@nixpkgs.nixlore.dev>
In-Reply-To: <41668@nixpkgs.nixlore.dev>
References: <41668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41668#issuecomment-395713573
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41668&attempt_id=4281f978-1509-4544-8ce9-3d8d63589f57)

Attempted: ngspice

Partial log (click to expand)
```
shrinking /nix/store/zr43m5v6f486fn73i4akr7fq9pcnr7vq-ngspice-28/lib/ngspice/digital.cm
shrinking /nix/store/zr43m5v6f486fn73i4akr7fq9pcnr7vq-ngspice-28/lib/ngspice/analog.cm
shrinking /nix/store/zr43m5v6f486fn73i4akr7fq9pcnr7vq-ngspice-28/lib/ngspice/xtradev.cm
shrinking /nix/store/zr43m5v6f486fn73i4akr7fq9pcnr7vq-ngspice-28/lib/ngspice/xtraevt.cm
shrinking /nix/store/zr43m5v6f486fn73i4akr7fq9pcnr7vq-ngspice-28/lib/ngspice/table.cm
gzipping man pages under /nix/store/zr43m5v6f486fn73i4akr7fq9pcnr7vq-ngspice-28/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zr43m5v6f486fn73i4akr7fq9pcnr7vq-ngspice-28/lib  /nix/store/zr43m5v6f486fn73i4akr7fq9pcnr7vq-ngspice-28/bin
patching script interpreter paths in /nix/store/zr43m5v6f486fn73i4akr7fq9pcnr7vq-ngspice-28
checking for references to /build in /nix/store/zr43m5v6f486fn73i4akr7fq9pcnr7vq-ngspice-28...
```
