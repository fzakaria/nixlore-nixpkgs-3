From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lighttpd: add Nextcloud sub-service
Date: Wed, 19 Oct 2016 23:11:06 +0000
Message-ID: <19703.r4977973@nixpkgs.nixlore.dev>
In-Reply-To: <19703@nixpkgs.nixlore.dev>
References: <19703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19703#pullrequestreview-4977973
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still feel we should make an abstraction for all webapps where configurations for different webservers can be defined. As my favourite httpd is nginx (though l have used lighty happily for many years :)), I would love to include an nginx vhost snippet but the current structure of this approach and of other webapps like those for apache doesn't really allow that. See #18977.

As for this PR, I vote for merging anyway because we don't have another Nextcloud module yet and it serves as an example how to get Nextcloud with php-fpm going. We can refactor later.
