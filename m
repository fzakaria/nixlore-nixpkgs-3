From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Werkzerg reloader crashes due to Nix wrapped scripts
Date: Fri, 26 Oct 2018 13:56:48 +0000
Message-ID: <33093.c433416533@nixpkgs.nixlore.dev>
In-Reply-To: <33093@nixpkgs.nixlore.dev>
References: <33093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33093#issuecomment-433416533
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround until this is fixed properly, `FLASK_ENV=development python -m flask run` seems to work fine, while `FLASK_ENV=development flask run` crashes with this bug.
