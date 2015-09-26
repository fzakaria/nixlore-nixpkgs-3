From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [emacs-24.5-mac-5.9] Error building on OS X El Capitan
Date: Sat, 26 Sep 2015 06:10:12 +0000
Message-ID: <9329.c143402362@nixpkgs.nixlore.dev>
In-Reply-To: <9329@nixpkgs.nixlore.dev>
References: <9329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9329#issuecomment-143402362
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@martinklepsch Do you have a `config.nix` file with a `packageOverrides` section? If so, just add `llvmPackages = recurseIntoAttrs llvmPackages_37;` to it. If not, see https://gist.github.com/dhess/476aa2342d53ffc6ff73.
