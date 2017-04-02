From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some Emacs packages got broken with 17.03
Date: Sun, 02 Apr 2017 13:18:44 +0000
Message-ID: <24540.c290985904@nixpkgs.nixlore.dev>
In-Reply-To: <24540@nixpkgs.nixlore.dev>
References: <24540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24540#issuecomment-290985904
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With regard to `ergoemacs-mode`---whatever it's baroque initialization code is doing, it is apparently not smart enough to simply `mkdir ~/.emacs.d/ergoemacs-extras/`, instead electing to get itself into some infinite-seeming loop.  I would suggest reporting a bug upstream.

Doing that `mkdir` manually allowed it to start, at which point I discovered it was apparently written by someone who doesn't actually like emacs---I barely escaped. :)  Good luck!
