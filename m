From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supercollider: add Emacs support (aka SCEL)
Date: Mon, 28 Apr 2014 05:35:52 +0000
Message-ID: <2426.c41524335@nixpkgs.nixlore.dev>
In-Reply-To: <2426@nixpkgs.nixlore.dev>
References: <2426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2426#issuecomment-41524335
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See `pkgs/applications/audio/projectm/default.nix`,
you can add `useSCEL` as a function argument, and adjust `buildInputs` and `cmakeFlags`
