From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcpflow: fix build
Date: Sat, 04 Nov 2017 14:42:02 +0000
Message-ID: <31243.c341901884@nixpkgs.nixlore.dev>
In-Reply-To: <31243@nixpkgs.nixlore.dev>
References: <31243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31243#issuecomment-341901884
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc I just built it locally :)

```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9w98wmaghaygpcg2arwgbmhksnyv13jp-tcpflow-1.4.6
shrinking /nix/store/9w98wmaghaygpcg2arwgbmhksnyv13jp-tcpflow-1.4.6/bin/tcpflow
gzipping man pages under /nix/store/9w98wmaghaygpcg2arwgbmhksnyv13jp-tcpflow-1.4.6/share/man/
stripping (with flags -S) in /nix/store/9w98wmaghaygpcg2arwgbmhksnyv13jp-tcpflow-1.4.6/bin
patching script interpreter paths in /nix/store/9w98wmaghaygpcg2arwgbmhksnyv13jp-tcpflow-1.4.6
checking for references to /tmp/nix-build-tcpflow-1.4.6.drv-0 in /nix/store/9w98wmaghaygpcg2arwgbmhksnyv13jp-tcpflow-1.4.6...
/nix/store/9w98wmaghaygpcg2arwgbmhksnyv13jp-tcpflow-1.4.6
```
