From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuPG 2 compatability issue
Date: Sat, 26 Dec 2015 12:51:11 +0000
Message-ID: <11912.c167322577@nixpkgs.nixlore.dev>
In-Reply-To: <11912@nixpkgs.nixlore.dev>
References: <11912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11912#issuecomment-167322577
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GPG installs this tools unconditionally. Apparently upstream intends it to be installed even if `gpg` is not provided by the installation. Not sure whether that's a good idea or not

I would say, however, that this topic should be reported to the authors of GNU Privacy Guard.
