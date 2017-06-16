From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dns-root-data: init at 2017-06-16
Date: Fri, 16 Jun 2017 07:57:58 +0000
Message-ID: <26613.c308960251@nixpkgs.nixlore.dev>
In-Reply-To: <26613@nixpkgs.nixlore.dev>
References: <26613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26613#issuecomment-308960251
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: on the new KSK but `unbound-anchor` only puts the current key into `root.keys` because the new one will be published via DNS on July 11, 2017. I didn't want to commit an unreproducible `root.keys`.
