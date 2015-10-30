From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: skip hsparql checks
Date: Fri, 30 Oct 2015 20:31:32 +0000
Message-ID: <10729.c152644455@nixpkgs.nixlore.dev>
In-Reply-To: <10729@nixpkgs.nixlore.dev>
References: <10729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10729#issuecomment-152644455
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't change hackage-packages.nix directly, since that is auto-generated. Instead, edit the `configuration-....nix` files (you will find examples on how to disable tests in these files)
