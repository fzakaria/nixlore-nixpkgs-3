From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swift: 5.0.2 -> 5.1.1
Date: Tue, 05 Nov 2019 13:48:01 +0000
Message-ID: <72120.c549829605@nixpkgs.nixlore.dev>
In-Reply-To: <72120@nixpkgs.nixlore.dev>
References: <72120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72120#issuecomment-549829605
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So close! Can we disable those, and do you have logs perhaps? Just curious what failures we run into.  I think this is ready as-is, but even better if we can start testing any part of (or most of) this!
Although I don't know if I can handle seeing the build fail due to a test after making it through everything else :P. Nevermind iterating on test fixups, although hopefully that could be done with a nix-shell or so...
