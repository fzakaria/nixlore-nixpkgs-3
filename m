From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running terraform in nix-shell is too slow
Date: Mon, 29 Oct 2018 15:51:29 +0000
Message-ID: <49285.c433964257@nixpkgs.nixlore.dev>
In-Reply-To: <49285@nixpkgs.nixlore.dev>
References: <49285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49285#issuecomment-433964257
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More people with similar issues:

1. https://nixos.org/nix-dev/2017-March/022919.html
2. https://stackoverflow.com/questions/39372157/how-to-use-nix-shell-properly-and-avoid-dumping-very-large-path

The core issue seems to be copying nixpkgs.
