From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbitcoin-protocol: init at 3.4.0
Date: Wed, 20 Dec 2017 18:09:48 +0000
Message-ID: <32906.r84850034@nixpkgs.nixlore.dev>
In-Reply-To: <32906@nixpkgs.nixlore.dev>
References: <32906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32906#pullrequestreview-84850034
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It is generally better to add libraries together with the programs that use them (in the same PR in different commits) because the build of the programs confirms that the libraries are packaged as needed.
