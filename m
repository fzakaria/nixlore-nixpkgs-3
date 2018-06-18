From: "simendsjo" <simendsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs NIX_PATH issue?
Date: Mon, 18 Jun 2018 20:19:16 +0000
Message-ID: <42131.c398182180@nixpkgs.nixlore.dev>
In-Reply-To: <42131@nixpkgs.nixlore.dev>
References: <42131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42131#issuecomment-398182180
X-GitHub-Login: simendsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which shell are you using inside emacs? eshell? term?

eshell, but it's unrelated to the shell. `(getenv "NIX_PATH")` returns `"nixpkgs"`

> Are you importing any env variables manually or by any package inside you emacs configuration?

Not consciously.. I'm using spacemacs.. I just tried running `emacs -q` and it seems NIX_PATH is set correctly. Guess it's some of the packages or spacemacs layers I'm using then. Not sure how I find out who's setting this though. I'm closing the issue as it's invalid. Thanks! :)
