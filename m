From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: 5.7.3p1 -> 5.7.3p2
Date: Sat, 06 Feb 2016 18:55:51 +0000
Message-ID: <12850.c180837957@nixpkgs.nixlore.dev>
In-Reply-To: <12850@nixpkgs.nixlore.dev>
References: <12850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12850#issuecomment-180837957
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick sanity check failed:

```
robin@graffel [06:53:44] [~/dev/nixpkgs] [romildo-update-opensmtpd *]
-> % ./result/bin/sendmail --help
[1]    32032 segmentation fault  ./result/bin/sendmail --help
```
