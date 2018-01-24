From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs as service -> replace emacs by emacsclient in relevant .desktop file
Date: Wed, 24 Jan 2018 15:35:59 +0000
Message-ID: <30396.c360173443@nixpkgs.nixlore.dev>
In-Reply-To: <30396@nixpkgs.nixlore.dev>
References: <30396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30396#issuecomment-360173443
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you run Emacs as a service in NixOS you already get emacsclient, not sure what you're asking here.  See https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/editors/emacs.nix#L9

It uses ``--create-frame`` situation dependent.
One might argue for adding ``--
no-wait``, but that has both up and downsides.
