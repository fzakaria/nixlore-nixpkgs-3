From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlint: init at 0.1.4
Date: Tue, 04 Apr 2017 19:44:23 +0000
Message-ID: <24631.c291610761@nixpkgs.nixlore.dev>
In-Reply-To: <24631@nixpkgs.nixlore.dev>
References: <24631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24631#issuecomment-291610761
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you need to add an override to `pkgs/development/ruby-modules/gem-config/default.nix` for `pg_query`
