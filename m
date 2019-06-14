From: "matthias-t" <matthias-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ip rule` not working on ARM64, `sslh.transparent` broken
Date: Fri, 14 Jun 2019 11:57:51 +0000
Message-ID: <61602.c502081165@nixpkgs.nixlore.dev>
In-Reply-To: <61602@nixpkgs.nixlore.dev>
References: <61602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61602#issuecomment-502081165
X-GitHub-Login: matthias-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my Raspberry Pi 3B:

```console
# zgrep -E 'CONFIG_IP(V6)?_MULTIPLE_TABLES' /proc/config.gz
CONFIG_IPV6_MULTIPLE_TABLES=y
```
