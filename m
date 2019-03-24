From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] composer2nix and phpPackages.language-server: init at 5.4.6
Date: Sun, 24 Mar 2019 19:55:43 +0000
Message-ID: <58208.c475993775@nixpkgs.nixlore.dev>
In-Reply-To: <58208@nixpkgs.nixlore.dev>
References: <58208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58208#issuecomment-475993775
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have fixed some small stuff in the postInstall hook with pre-generating stubs of PHP functions that are write once and required to be located in the vendor directory of composer. So this is perfect to do on build time because it results in a package that just works :-)
