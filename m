From: "saitoha" <saitoha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 320 -> 325
Date: Tue, 14 Jun 2016 15:38:45 +0000
Message-ID: <16135.c225922370@nixpkgs.nixlore.dev>
In-Reply-To: <16135@nixpkgs.nixlore.dev>
References: <16135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16135#issuecomment-225922370
X-GitHub-Login: saitoha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vrthra ./sixel-256.support.patch is no longer needed.
https://github.com/saitoha/libsixel/issues/47

It also can be set with the following xterm-specific escape sequence by applications.
printf '\033[?1;3;256S'
