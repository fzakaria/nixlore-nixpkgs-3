From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud module: changing config doesn't propagate to the module
Date: Sun, 18 Nov 2018 12:57:26 +0000
Message-ID: <49783.c439690926@nixpkgs.nixlore.dev>
In-Reply-To: <49783@nixpkgs.nixlore.dev>
References: <49783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49783#issuecomment-439690926
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nextcloud edits it's `config.php` in a lot of different places, so having it generated through Nix currently isn't possible. 
https://github.com/nextcloud/server/issues/11075 digs into that already, I added a comments about our use case here too.
