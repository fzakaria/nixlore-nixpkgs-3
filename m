From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kwallet doesn't unlock on login
Date: Wed, 02 Oct 2019 04:51:08 +0000
Message-ID: <69632.c537334016@nixpkgs.nixlore.dev>
In-Reply-To: <69632@nixpkgs.nixlore.dev>
References: <69632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69632#issuecomment-537334016
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for reference: I was missing `pkgs.kwallet-pam` from `environment.systemPackages`. Adding the package there and having some tool that runs autostart desktop files should do the trick (and also having the PR fix).
