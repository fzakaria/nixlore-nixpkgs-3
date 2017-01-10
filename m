From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: load configuration files from global sysconfdir /etc
Date: Tue, 10 Jan 2017 02:22:31 +0000
Message-ID: <21648.c271468333@nixpkgs.nixlore.dev>
In-Reply-To: <21648@nixpkgs.nixlore.dev>
References: <21648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21648#issuecomment-271468333
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of curiosity, why load it from /etc, instead of a configuration in the nix store? This seems a bit antithetical to NixOS.
