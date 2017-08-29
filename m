From: "mkgvt" <mkgvt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot sets efivar LoaderEntryDefault, which overrides default in /boot/loader/loader.conf
Date: Tue, 29 Aug 2017 17:37:10 +0000
Message-ID: <28445.c325738576@nixpkgs.nixlore.dev>
In-Reply-To: <28445@nixpkgs.nixlore.dev>
References: <28445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28445#issuecomment-325738576
X-GitHub-Login: mkgvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsetting the efivar worked for me too.
