From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-universal-prefetch: init at 0.2.0
Date: Tue, 15 Jan 2019 02:30:42 +0000
Message-ID: <53436.c454245201@nixpkgs.nixlore.dev>
In-Reply-To: <53436@nixpkgs.nixlore.dev>
References: <53436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53436#issuecomment-454245201
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update (0.2.0) adds support for nix 2.2's new error message. It also supports `builtins.fetchurl` which has a different message.

All this is now tested, though not tested in this build as the test is made using nix.
