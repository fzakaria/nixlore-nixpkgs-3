From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slang: respect TERMINFO_DIRS and ignore FHS paths
Date: Mon, 26 Nov 2018 09:03:56 +0000
Message-ID: <50976.c441565376@nixpkgs.nixlore.dev>
In-Reply-To: <50976@nixpkgs.nixlore.dev>
References: <50976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50976#issuecomment-441565376
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50976&attempt_id=5c5f8ff9-0e40-4186-b69f-901ac71ba6ee)

Attempted: slang

Partial log (click to expand)
```
checking for references to /build/ in /nix/store/p2nnjr1bdxsk8p5f2sd7l8fcj8pdynkr-slang-2.3.2-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/5fj1ki0sa2ya2valw567lgislrblmq2g-slang-2.3.2-man
gzipping man pages under /nix/store/5fj1ki0sa2ya2valw567lgislrblmq2g-slang-2.3.2-man/share/man/
strip is /nix/store/br51frm28n8n85bs9wrcx6g8rpa42ain-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5fj1ki0sa2ya2valw567lgislrblmq2g-slang-2.3.2-man
checking for references to /build/ in /nix/store/5fj1ki0sa2ya2valw567lgislrblmq2g-slang-2.3.2-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/ck43lhfrkrdfw7jr1vhadfpd76vp6rqb-slang-2.3.2-doc
strip is /nix/store/br51frm28n8n85bs9wrcx6g8rpa42ain-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ck43lhfrkrdfw7jr1vhadfpd76vp6rqb-slang-2.3.2-doc
checking for references to /build/ in /nix/store/ck43lhfrkrdfw7jr1vhadfpd76vp6rqb-slang-2.3.2-doc...
```
