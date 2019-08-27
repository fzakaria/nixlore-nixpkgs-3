From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cups-brother-hl3140cw fails to build
Date: Tue, 27 Aug 2019 20:30:11 +0000
Message-ID: <67577.c525470159@nixpkgs.nixlore.dev>
In-Reply-To: <67577@nixpkgs.nixlore.dev>
References: <67577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67577#issuecomment-525470159
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hardened kernel does not support running 32-bit binaries, see #51097
