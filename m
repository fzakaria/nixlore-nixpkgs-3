From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: php-fpm and nextcloud-setup services fail when nginx is not enabled
Date: Tue, 14 Jul 2020 17:20:52 +0000
Message-ID: <69261.c658306789@nixpkgs.nixlore.dev>
In-Reply-To: <69261@nixpkgs.nixlore.dev>
References: <69261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69261#issuecomment-658306789
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because of this, running nextcloud on nixos is unnecessary difficult. There is No documentation or hint telling one has to enable the nginx server. Why is it not enabled by default?
I think the module should either have working defaults or raise an error if some mandatory field is missing.
