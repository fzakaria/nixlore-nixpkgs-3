From: "stesie" <stesie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: fix build wrt. new postgres.dev build output
Date: Tue, 26 Sep 2017 10:18:14 +0000
Message-ID: <29794.c332153899@nixpkgs.nixlore.dev>
In-Reply-To: <29794@nixpkgs.nixlore.dev>
References: <29794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29794#issuecomment-332153899
X-GitHub-Login: stesie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

anyone got an idea what's going wrong on travis?

```
checking for LDAP support... yes
checking for LDAP Cyrus SASL support... /nix/store/s2p90ypc87czsm5kicyxc2ija0jdy9zi-cyrus-sasl-2.1.26-dev
checking size of long int... 8
configure: error: Cannot find ldap libraries in /usr/lib.
builder for ‘/nix/store/cp4b4zwxc3lpcradsm67cc465hhyghqm-php-5.6.31.drv’ failed with exit code 1
error: build of ‘/nix/store/cp4b4zwxc3lpcradsm67cc465hhyghqm-php-5.6.31.drv’ failed
```

... locally `nox-review` just compiled `php56` fine
