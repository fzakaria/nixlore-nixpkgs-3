From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drawing: init at 0.4.10
Date: Mon, 17 Feb 2020 00:27:35 +0000
Message-ID: <79876.r359442341@nixpkgs.nixlore.dev>
In-Reply-To: <79876@nixpkgs.nixlore.dev>
References: <79876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79876#pullrequestreview-359442341
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Several corrections to the packaging were needed, and I had some questions.
This is essentially the cannonical way we package pygobject using applications, example https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/lollypop/default.nix.

Here's some documentation for reference https://nixos.org/nixpkgs/manual/#sec-language-gnome.
