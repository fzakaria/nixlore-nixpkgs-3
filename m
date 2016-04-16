From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify fails with 'undefined symbol SSL_CTX_set_alpn_protos'
Date: Sat, 16 Apr 2016 02:37:54 +0000
Message-ID: <14729.c210721419@nixpkgs.nixlore.dev>
In-Reply-To: <14729@nixpkgs.nixlore.dev>
References: <14729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14729#issuecomment-210721419
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it is already fixed in master, it is just a matter of waiting until nixos-unstable catches up (it is currently quite stale). @wandernauta you must either fix this via a local override or switch to the release channel (recommended).
