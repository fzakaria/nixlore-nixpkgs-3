From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkcert: init at 1.3.0
Date: Sat, 13 Apr 2019 23:44:06 +0000
Message-ID: <59410.c482898960@nixpkgs.nixlore.dev>
In-Reply-To: <59410@nixpkgs.nixlore.dev>
References: <59410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59410#issuecomment-482898960
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix/store/2ws9cmamvr7xyvdg4d2nnd1bmr1zjrrq-bootstrap-tools/bin/mkdir -p '/nix/store/c5bf6pj9hhf0n5yn8i3h7fg87n8rwcay-curl-7.64.0-man/share/man/man1'
mkdir: cannot create directory '/nix/store/c5bf6pj9hhf0n5yn8i3h7fg87n8rwcay-curl-7.64.0-man/share/man/man1': File exists
make[4]: *** [Makefile:552: install-man1] Error 1
make[4]: Leaving directory '/private/tmp/nix-build-curl-7.64.0.drv-0/curl-7.64.0/docs'
make[3]: *** [Makefile:765: install-am] Error 2
make[3]: Leaving directory '/private/tmp/nix-build-curl-7.64.0.drv-0/curl-7.64.0/docs'
make[2]: *** [Makefile:601: install-recursive] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-curl-7.64.0.drv-0/curl-7.64.0/docs'
make[1]: *** [Makefile:1958: install-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-curl-7.64.0.drv-0/curl-7.64.0/src'
make: *** [Makefile:920: install-recursive] Error 1
builder for '/nix/store/r0hxp7cyqaf4p48l1k1784hfpv7ccy8k-curl-7.64.0.drv' failed with exit code 2
```

Seems to be am unrelated failure on Darwin.
