From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Submit/php fpm
Date: Tue, 04 Mar 2014 12:58:26 +0000
Message-ID: <487.c36621179@nixpkgs.nixlore.dev>
In-Reply-To: <487@nixpkgs.nixlore.dev>
References: <487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487#issuecomment-36621179
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just enabled php-fm in php 5.4, as I didn't know about this PR. The current policy in nixpkgs is to have separate files for each version, and whether or not you like that policy (I do) this can't be merged as-is. Additionally, it would be nice if you separated this out into more granular commits that each do one thing to make for easier review and, if desired, cherry-picking.
