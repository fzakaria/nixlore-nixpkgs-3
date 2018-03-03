From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: 2.2.33.2 -> 2.2.34
Date: Sat, 03 Mar 2018 11:45:40 +0000
Message-ID: <36244.c370141419@nixpkgs.nixlore.dev>
In-Reply-To: <36244@nixpkgs.nixlore.dev>
References: <36244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36244#issuecomment-370141419
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36244&attempt_id=438afda7-0826-4437-aae6-04868abcae78)

Partial log (click to expand)
```
shrinking /nix/store/wzz09ad2smr8whc4n452a2jjwh3fsk6p-dovecot-2.2.34/lib/dovecot/lib21_fts_lucene_plugin.so
shrinking /nix/store/wzz09ad2smr8whc4n452a2jjwh3fsk6p-dovecot-2.2.34/lib/dovecot/lib20_mailbox_alias_plugin.so
shrinking /nix/store/wzz09ad2smr8whc4n452a2jjwh3fsk6p-dovecot-2.2.34/lib/dovecot/lib10_last_login_plugin.so
gzipping man pages under /nix/store/wzz09ad2smr8whc4n452a2jjwh3fsk6p-dovecot-2.2.34/share/man/
stripping (with flags -S) in /nix/store/wzz09ad2smr8whc4n452a2jjwh3fsk6p-dovecot-2.2.34/lib  /nix/store/wzz09ad2smr8whc4n452a2jjwh3fsk6p-dovecot-2.2.34/libexec  /nix/store/wzz09ad2smr8whc4n452a2jjwh3fsk6p-dovecot-2.2.34/bin  /nix/store/wzz09ad2smr8whc4n452a2jjwh3fsk6p-dovecot-2.2.34/sbin 
patching script interpreter paths in /nix/store/wzz09ad2smr8whc4n452a2jjwh3fsk6p-dovecot-2.2.34
/nix/store/wzz09ad2smr8whc4n452a2jjwh3fsk6p-dovecot-2.2.34/libexec/dovecot/decode2text.sh: interpreter directive changed from "/bin/sh" to "/nix/store/jgw8hxx7wzkyhb2dr9hwsd9h2caaasdc-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-dovecot-2.2.34.drv-0 in /nix/store/wzz09ad2smr8whc4n452a2jjwh3fsk6p-dovecot-2.2.34...
moving /nix/store/wzz09ad2smr8whc4n452a2jjwh3fsk6p-dovecot-2.2.34/sbin/* to /nix/store/wzz09ad2smr8whc4n452a2jjwh3fsk6p-dovecot-2.2.34/bin
/nix/store/wzz09ad2smr8whc4n452a2jjwh3fsk6p-dovecot-2.2.34
```
