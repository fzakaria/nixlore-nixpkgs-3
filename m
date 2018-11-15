From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.ClusterSSH: init at 4.13.2
Date: Thu, 15 Nov 2018 01:46:58 +0000
Message-ID: <48857.c438885674@nixpkgs.nixlore.dev>
In-Reply-To: <48857@nixpkgs.nixlore.dev>
References: <48857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48857#issuecomment-438885674
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48857&attempt_id=6590eee6-7f1e-45a1-9d66-030ddc4958ee)

Attempted: perlPackages.ClusterSSH

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wbp00fgb02vyq50gavpa7xa5amch0q2h-perl5.28.0-App-ClusterSSH-4.13.2/lib  /nix/store/wbp00fgb02vyq50gavpa7xa5amch0q2h-perl5.28.0-App-ClusterSSH-4.13.2/bin
patching script interpreter paths in /nix/store/wbp00fgb02vyq50gavpa7xa5amch0q2h-perl5.28.0-App-ClusterSSH-4.13.2
checking for references to /build in /nix/store/wbp00fgb02vyq50gavpa7xa5amch0q2h-perl5.28.0-App-ClusterSSH-4.13.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/2zsrgyrs6xiikz1191rs6vbnk5pr3pbk-perl5.28.0-App-ClusterSSH-4.13.2-devdoc
gzipping man pages under /nix/store/2zsrgyrs6xiikz1191rs6vbnk5pr3pbk-perl5.28.0-App-ClusterSSH-4.13.2-devdoc/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2zsrgyrs6xiikz1191rs6vbnk5pr3pbk-perl5.28.0-App-ClusterSSH-4.13.2-devdoc
checking for references to /build in /nix/store/2zsrgyrs6xiikz1191rs6vbnk5pr3pbk-perl5.28.0-App-ClusterSSH-4.13.2-devdoc...
/nix/store/wbp00fgb02vyq50gavpa7xa5amch0q2h-perl5.28.0-App-ClusterSSH-4.13.2
```
