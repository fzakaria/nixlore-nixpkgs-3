From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover: move out of python-packages.nix
Date: Mon, 14 Nov 2016 20:48:29 +0000
Message-ID: <20417.c260457929@nixpkgs.nixlore.dev>
In-Reply-To: <20417@nixpkgs.nixlore.dev>
References: <20417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20417#issuecomment-260457929
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Thought this change, as it is, may break people's existing installation as it moves plover from pkgs.python27Packages.plover to pkgs.plover.

That is a small change. If people complain we can always add an alias.
