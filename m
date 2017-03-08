From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox, firefox-bin: 51.0.1 -> 52.0, firefox-esr: 45.7esr -> 52.0esr
Date: Wed, 08 Mar 2017 11:21:40 +0000
Message-ID: <23599.c285015869@nixpkgs.nixlore.dev>
In-Reply-To: <23599@nixpkgs.nixlore.dev>
References: <23599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23599#issuecomment-285015869
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that our NSS needs an update as well.
```
checking for nss-config... /nix/store/mjbccpz6whnaj54z8dmzv055r0w97y8b-nss-3.28.1-dev/bin/nss-config
checking for NSS - version >= 3.28.3... no
configure: error: you don't have NSS installed or your version is too old
```
