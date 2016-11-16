From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.6: darwin compatibility
Date: Wed, 16 Nov 2016 14:28:35 +0000
Message-ID: <20455.c260960473@nixpkgs.nixlore.dev>
In-Reply-To: <20455@nixpkgs.nixlore.dev>
References: <20455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20455#issuecomment-260960473
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acowley i am not really an expert on qt osx deployment, but i recall that the steps followed by pgadmin4 are quite the same as in the above qt tutorial: [pgadmin4-complete-bundle.sh](https://git.postgresql.org/gitweb/?p=pgadmin4.git;a=blob;f=pkg/mac/complete-bundle.sh;h=f954d11541cb9057c4a5579cdc396779dbdae3fc;hb=HEAD)

However, i am sure that following [Lines 131-134](https://git.postgresql.org/gitweb/?p=pgadmin4.git;a=blob;f=pkg/mac/complete-bundle.sh;h=f954d11541cb9057c4a5579cdc396779dbdae3fc;hb=HEAD#l131) in this pgadmin4 script need nix-related patching. Thus, mac app qt packages will not work without maintaining some patches.
