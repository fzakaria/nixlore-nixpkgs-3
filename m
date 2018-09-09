From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kodiPlugins: add YATP, drop exodus
Date: Sun, 09 Sep 2018 11:13:14 +0000
Message-ID: <46403.c419708663@nixpkgs.nixlore.dev>
In-Reply-To: <46403@nixpkgs.nixlore.dev>
References: <46403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46403#issuecomment-419708663
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46403&attempt_id=b2b446e1-2f63-4435-84fd-940aa26e3ee4)

Attempted: kodiPlugins.simpleplugin, kodiPlugins.yatp

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3pvz9s1ksqg5jf7avfgms7y0ipd1q9h3-kodi-plugin-yatp-3.3.2
patching script interpreter paths in /nix/store/3pvz9s1ksqg5jf7avfgms7y0ipd1q9h3-kodi-plugin-yatp-3.3.2
checking for references to /build in /nix/store/3pvz9s1ksqg5jf7avfgms7y0ipd1q9h3-kodi-plugin-yatp-3.3.2...
/nix/store/bvnbh70qlxdjhp2dafj69zn8c36zzh1h-kodi-plugin-simpleplugin-2.3.2
/nix/store/3pvz9s1ksqg5jf7avfgms7y0ipd1q9h3-kodi-plugin-yatp-3.3.2
```
