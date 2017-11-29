From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable Chez Scheme on Darwin
Date: Wed, 29 Nov 2017 20:06:16 +0000
Message-ID: <32177.r79980165@nixpkgs.nixlore.dev>
In-Reply-To: <32177@nixpkgs.nixlore.dev>
References: <32177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32177#pullrequestreview-79980165
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-darwin

```
if [ yes = yes ] ; then gzip -f /nix/store/dqjv5846kdfrfb5zdcdqbsiw401fgmhr-chez-scheme-9.5-20171109/share/man/man1/petite.1 ; fi
./installsh -o "" -g "" -d -m 755 /nix/store/dqjv5846kdfrfb5zdcdqbsiw401fgmhr-chez-scheme-9.5-20171109/lib/csv9.5.1/examples
./installsh -o "" -g "" -m 444 ../examples/* /nix/store/dqjv5846kdfrfb5zdcdqbsiw401fgmhr-chez-scheme-9.5-20171109/lib/csv9.5.1/examples
post-installation fixup
gzipping man pages under /nix/store/dqjv5846kdfrfb5zdcdqbsiw401fgmhr-chez-scheme-9.5-20171109/share/man/
stripping (with flags -S) in /nix/store/dqjv5846kdfrfb5zdcdqbsiw401fgmhr-chez-scheme-9.5-20171109/lib  /nix/store/dqjv5846kdfrfb5zdcdqbsiw401fgmhr-chez-scheme-9.5-20171109/bin
patching script interpreter paths in /nix/store/dqjv5846kdfrfb5zdcdqbsiw401fgmhr-chez-scheme-9.5-20171109
copying 1 paths...
copying path '/nix/store/dqjv5846kdfrfb5zdcdqbsiw401fgmhr-chez-scheme-9.5-20171109' from 'ssh://mac1'...
/nix/store/dqjv5846kdfrfb5zdcdqbsiw401fgmhr-chez-scheme-9.5-20171109
```
