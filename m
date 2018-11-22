From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Thu, 22 Nov 2018 22:52:33 +0000
Message-ID: <48423.c441130741@nixpkgs.nixlore.dev>
In-Reply-To: <48423@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#issuecomment-441130741
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, no grep/awk/bc/sed magic.

I ended up ditching the associative array and moving to namespaced globals, with all the renaming happening in one place (and parity between the variable names in the command-line and the config files).
