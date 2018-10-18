From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pkgs.nixos function
Date: Thu, 18 Oct 2018 13:57:27 +0000
Message-ID: <32422.c431018820@nixpkgs.nixlore.dev>
In-Reply-To: <32422@nixpkgs.nixlore.dev>
References: <32422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32422#issuecomment-431018820
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The same trick should work for anything that's accessible in a module, including options. If you want to add config and options, the best way I think is to open a pull request.

I think I'd prefer removing `.config.system.build` instead, but it's in a release and therefore legacy we don't want to break now I guess >.<
