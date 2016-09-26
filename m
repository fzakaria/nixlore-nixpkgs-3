From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug Fix Bonanza: Triage Vulnerabilities Since 16.03 (Vulnerability Roundup 1)
Date: Mon, 26 Sep 2016 15:26:56 +0000
Message-ID: <18856.c249603890@nixpkgs.nixlore.dev>
In-Reply-To: <18856@nixpkgs.nixlore.dev>
References: <18856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18856#issuecomment-249603890
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~There are some fresh OpenSSL vulns (https://www.openssl.org/news/secadv/20160926.txt); we need to bump OpenSSL 1.1.0 -> 1.1.0b and 1.0.2i -> 1.0.2j.
I'm using libressl and I'd rather not build everything with openssl to check, so I won't be opening a PR for this, but please add this to the list of TODOs.~~ @fpletz is too fast for me!
