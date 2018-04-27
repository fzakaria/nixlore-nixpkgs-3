From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs defaultLocale is not set by NixOS defaultLocale.
Date: Fri, 27 Apr 2018 19:54:06 +0000
Message-ID: <39610.c385077024@nixpkgs.nixlore.dev>
In-Reply-To: <39610@nixpkgs.nixlore.dev>
References: <39610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39610#issuecomment-385077024
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I didn't even realize that ```config.i18n.defaultLocale``` existed. Is there any documentation for it? I'm interested in standardizing these configs in Nixpkgs (#39580). In some ways it overlaps with the NixOS module system.
