From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libEGL.so.1: undefined reference to `wl_proxy_*`
Date: Sun, 02 Oct 2016 12:31:56 +0000
Message-ID: <16779.c250969017@nixpkgs.nixlore.dev>
In-Reply-To: <16779@nixpkgs.nixlore.dev>
References: <16779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16779#issuecomment-250969017
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

truecrypt seems to be affected as well as reported in https://github.com/NixOS/nixpkgs/issues/19162

---

Unfortunately, truecrypt does not even yield help text when trying `truecrypt --help`. I tried `truecrypt -t` which should start truecrypt in text-mode, but that yields the same error as reported in the issue linked above.
