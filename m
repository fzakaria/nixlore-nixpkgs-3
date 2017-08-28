From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 17.03 channel asks user to install unavailable and outdated version of oraclejdk8
Date: Mon, 28 Aug 2017 18:48:47 +0000
Message-ID: <28632.c325443476@nixpkgs.nixlore.dev>
In-Reply-To: <28632@nixpkgs.nixlore.dev>
References: <28632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28632#issuecomment-325443476
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The purpose of stable channels is to receive only security updates and important bugfixes.  I don't know if this is the case; it's certainly not a simple "URL change" but an update.  We don't even have `oraclejdk8.meta.maintainers`...

As for Oracle requiring accounts etc., nixpkgs can't help that one at all.
