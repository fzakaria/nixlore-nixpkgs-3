From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby-zoom: init at 4.1.0
Date: Mon, 24 Oct 2016 08:29:00 +0000
Message-ID: <19799.c255678756@nixpkgs.nixlore.dev>
In-Reply-To: <19799@nixpkgs.nixlore.dev>
References: <19799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19799#issuecomment-255678756
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 it probably needs to be passed to the `ruby-terminfo` gem derivation. One way to do that is to create a global override for that gem over here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ruby-modules/gem-config/default.nix .
