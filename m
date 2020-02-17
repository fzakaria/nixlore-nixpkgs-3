From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: wrapper: add hunspell dirs to DICPATH
Date: Mon, 17 Feb 2020 14:08:47 +0000
Message-ID: <80353.c587010718@nixpkgs.nixlore.dev>
In-Reply-To: <80353@nixpkgs.nixlore.dev>
References: <80353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80353#issuecomment-587010718
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please note that installing dictionaries using `environment.systemPackages` may not work (#80329), this can be worked around by adding `environment.pathsToLink = [ "/share/hunspell" ];` to your `configuration.nix`.
