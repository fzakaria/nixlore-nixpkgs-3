From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] a52dec: add -fPIC to CFLAGS
Date: Tue, 27 Feb 2018 20:05:04 +0000
Message-ID: <35895.c369008364@nixpkgs.nixlore.dev>
In-Reply-To: <35895@nixpkgs.nixlore.dev>
References: <35895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35895#issuecomment-369008364
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-1: this is handled by hardening, please override hardeningDisable if you are setting it elsewhere, this does not belong in upstream nixpkgs.

Closing if there is no further reason, other than having hardening disabled manually.
