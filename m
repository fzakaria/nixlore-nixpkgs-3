From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use the Yubikey Neo as a smartcard in GnuPG?
Date: Mon, 13 Jun 2016 11:46:57 +0000
Message-ID: <15960.c225558852@nixpkgs.nixlore.dev>
In-Reply-To: <15960@nixpkgs.nixlore.dev>
References: <15960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15960#issuecomment-225558852
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the issue was related to $HOME/.gnupg being a mount of a FAT32 partition.
