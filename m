From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Jupyterhub
Date: Sat, 20 Jan 2018 19:20:47 +0000
Message-ID: <31871.r90312082@nixpkgs.nixlore.dev>
In-Reply-To: <31871@nixpkgs.nixlore.dev>
References: <31871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31871#pullrequestreview-90312082
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
/tmp/nix-build-python3.6-jupyterhub-0.8.1.drv-0/jupyterhub-0.8.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pr65n8611y7y5hknfcdkkdnni934z4dv-python3.6-jupyterhub-0.8.1
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pr65n8611y7y5hknfcdkkdnni934z4dv-python3.6-jupyterhub-0.8.1/lib  /nix/store/pr65n8611y7y5hknfcdkkdnni934z4dv-python3.6-jupyterhub-0.8.1/bin 
patching script interpreter paths in /nix/store/pr65n8611y7y5hknfcdkkdnni934z4dv-python3.6-jupyterhub-0.8.1
checking for references to /tmp/nix-build-python3.6-jupyterhub-0.8.1.drv-0 in /nix/store/pr65n8611y7y5hknfcdkkdnni934z4dv-python3.6-jupyterhub-0.8.1...
wrapping `/nix/store/pr65n8611y7y5hknfcdkkdnni934z4dv-python3.6-jupyterhub-0.8.1/bin/jupyterhub-singleuser'...
wrapping `/nix/store/pr65n8611y7y5hknfcdkkdnni934z4dv-python3.6-jupyterhub-0.8.1/bin/jupyterhub'...
error: build of ‘/nix/store/b6b9xhljbc9sgk500lfhb7w0pysjk6lp-python2.7-jupyterhub-0.8.1.drv’ failed
```
