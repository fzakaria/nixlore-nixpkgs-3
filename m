From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 61: uw-imap-2007f: 1 advisory
Date: Sat, 14 Mar 2020 07:24:33 +0000
Message-ID: <55393.c599022394@nixpkgs.nixlore.dev>
In-Reply-To: <55393@nixpkgs.nixlore.dev>
References: <55393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55393#issuecomment-599022394
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see a vendored version in PHP, only the PHP extension source code that depends on the uw-imap library. Do you have a pointer?

In any case, the other dependencies would also need vendoring to work. It seems simpler to switch to e.g. pulling Debian's orig.tgz and patches (which contain these CVE fixes) ?

In any case this package is abandonware now, so the only thing left now is CVEs for ever :)
