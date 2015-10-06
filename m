From: "xuzhao9" <xuzhao9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [emacs-24.5-mac-5.9] Error building on OS X El Capitan
Date: Tue, 06 Oct 2015 14:57:23 +0000
Message-ID: <9329.c145884445@nixpkgs.nixlore.dev>
In-Reply-To: <9329@nixpkgs.nixlore.dev>
References: <9329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9329#issuecomment-145884445
X-GitHub-Login: xuzhao9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use https://gist.github.com/dhess/476aa2342d53ffc6ff73 and run:

   nix-env -i emacs

It seems nix is compiling everything including perl and python 2.7.10. Binary cache not working under this configuration?
