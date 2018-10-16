From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: 1.19.0.5 -> 1.19.2
Date: Tue, 16 Oct 2018 07:25:57 +0000
Message-ID: <48534.c430130114@nixpkgs.nixlore.dev>
In-Reply-To: <48534@nixpkgs.nixlore.dev>
References: <48534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48534#issuecomment-430130114
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48534&attempt_id=138ead5a-8695-4ae6-a8ae-66a1c995c340)

Attempted: dpkg

Partial log (click to expand)
```
shrinking /nix/store/jb5rzbq48hgm644fvwpwcprpwscix3a9-dpkg-1.19.2/bin/update-alternatives
shrinking /nix/store/jb5rzbq48hgm644fvwpwcprpwscix3a9-dpkg-1.19.2/bin/dpkg
shrinking /nix/store/jb5rzbq48hgm644fvwpwcprpwscix3a9-dpkg-1.19.2/bin/dpkg-statoverride
shrinking /nix/store/jb5rzbq48hgm644fvwpwcprpwscix3a9-dpkg-1.19.2/sbin/start-stop-daemon
gzipping man pages under /nix/store/jb5rzbq48hgm644fvwpwcprpwscix3a9-dpkg-1.19.2/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jb5rzbq48hgm644fvwpwcprpwscix3a9-dpkg-1.19.2/lib  /nix/store/jb5rzbq48hgm644fvwpwcprpwscix3a9-dpkg-1.19.2/bin  /nix/store/jb5rzbq48hgm644fvwpwcprpwscix3a9-dpkg-1.19.2/sbin
patching script interpreter paths in /nix/store/jb5rzbq48hgm644fvwpwcprpwscix3a9-dpkg-1.19.2
checking for references to /build in /nix/store/jb5rzbq48hgm644fvwpwcprpwscix3a9-dpkg-1.19.2...
moving /nix/store/jb5rzbq48hgm644fvwpwcprpwscix3a9-dpkg-1.19.2/sbin/* to /nix/store/jb5rzbq48hgm644fvwpwcprpwscix3a9-dpkg-1.19.2/bin
```
