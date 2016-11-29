From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clisp doesn't build on Darwin
Date: Tue, 29 Nov 2016 21:59:03 +0000
Message-ID: <20062.c263713005@nixpkgs.nixlore.dev>
In-Reply-To: <20062@nixpkgs.nixlore.dev>
References: <20062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20062#issuecomment-263713005
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, is it possible that there was a problem with the build slave
rather than the clisp package?

The build log seems to be cut off:
https://hydra.nixos.org/build/44199489/log/tail-reload

configure: ** I18N (Common)
checking how to remove colons from paths... (cached) echo $x
checking for CLISP version... building of ‘/nix/store/9lfq33q56knrd2wabak304gv1wxsgg57-clisp-2.49’ timed out after 7200 seconds of silence
