From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mediawiki: init service to replace httpd subservice
Date: Sat, 29 Jun 2019 13:43:54 +0000
Message-ID: <62748.c506957988@nixpkgs.nixlore.dev>
In-Reply-To: <62748@nixpkgs.nixlore.dev>
References: <62748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62748#issuecomment-506957988
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@redvers what would be the most common commands used for maintenance (ie. what `php` files under `maintenance/`) with `mediawiki`?

On a side note there has been some changes going on with `phpfpm` and `mysql` in master recently that are causing problems for this module, so it probably shouldn't be merged until those are resolved.
