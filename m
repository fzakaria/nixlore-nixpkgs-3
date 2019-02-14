From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs daemon doesn't see SSH_AUTH_SOCK from gnupg
Date: Thu, 14 Feb 2019 14:37:20 +0000
Message-ID: <55733.c463649923@nixpkgs.nixlore.dev>
In-Reply-To: <55733@nixpkgs.nixlore.dev>
References: <55733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55733#issuecomment-463649923
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does ```systemctl --user import-environment SSH_AUTH_SOCK``` help with the issue? You might have to restart emacs with ```systemctl --user restart emacs``` to see the effect.
