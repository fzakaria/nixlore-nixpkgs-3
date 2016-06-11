From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tt-rss service: init at 16.3
Date: Sat, 11 Jun 2016 09:15:42 +0000
Message-ID: <16132.c225346488@nixpkgs.nixlore.dev>
In-Reply-To: <16132@nixpkgs.nixlore.dev>
References: <16132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16132#issuecomment-225346488
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be awesome if you find the time to add a documentation chapter with the sample configuration from your gist :+1: 
Also it may be better to check in preStart if the directory exists and if it does skip parts of the  initialization.
And maybe symlink the config instead of copying - that way it is read only in the nixstore and nobody is tempted to edit it an gets frustrated when it's overwritten on the next nixos rebuild
