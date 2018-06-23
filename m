From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild ignores --no-build-output
Date: Sat, 23 Jun 2018 20:42:37 +0000
Message-ID: <12990.c399709502@nixpkgs.nixlore.dev>
In-Reply-To: <12990@nixpkgs.nixlore.dev>
References: <12990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12990#issuecomment-399709502
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-rebuild` doesn’t have a `--no-build-output` switch, because it kind of doesn’t make sense (it never creates a symlink to the created store paths).
