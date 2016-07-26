From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Emacspeak add at 44
Date: Tue, 26 Jul 2016 21:30:05 +0000
Message-ID: <17022.c235411603@nixpkgs.nixlore.dev>
In-Reply-To: <17022@nixpkgs.nixlore.dev>
References: <17022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17022#issuecomment-235411603
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, @ttuegel the `emacspeak` executable works, but it does not seem to work as a `(require 'emacspeak)`, only as `(load "/nix/...emacspeak-44.0/share/emacs/site-lisp/emacspeak/lisp/emacspeak-setup.el")` though not sure if this is due to emacspeak or my packaging
