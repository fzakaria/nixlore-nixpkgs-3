From: "dkellner" <dkellner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutt lacking useful default configuration for S/MIME and GnuPG
Date: Thu, 02 Nov 2017 21:11:59 +0000
Message-ID: <31102.c341559533@nixpkgs.nixlore.dev>
In-Reply-To: <31102@nixpkgs.nixlore.dev>
References: <31102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31102#issuecomment-341559533
X-GitHub-Login: dkellner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would not not source the whole files, as they contain other settings, too - like enabling signing by default. And we would have to use proper paths to the `openssl`, `gpg` and `pgpewrap` binaries.

Let me know if I can help you by preparing versions of those files with just the needed settings (maybe just the ones with a `_command` suffix?!).
