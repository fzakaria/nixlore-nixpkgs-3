From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shotwell: not storing configuration ("Using the 'memory' GSettings backend")
Date: Mon, 22 Dec 2014 09:11:11 +0000
Message-ID: <5433.c67815914@nixpkgs.nixlore.dev>
In-Reply-To: <5433@nixpkgs.nixlore.dev>
References: <5433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5433#issuecomment-67815914
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try wrapping the binary with `--prefix GIO_EXTRA_MODULES : "${gnome3.dconf}/lib/gio/modules"`. Also on your non-nixos system you should have dconf installed at least.
