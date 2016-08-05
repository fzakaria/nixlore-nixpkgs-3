From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.47.1 -> 7.50.0
Date: Fri, 05 Aug 2016 09:03:28 +0000
Message-ID: <17152.c237798941@nixpkgs.nixlore.dev>
In-Reply-To: <17152@nixpkgs.nixlore.dev>
References: <17152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17152#issuecomment-237798941
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this broke nix on darwin and many other packages because of https://github.com/curl/curl/issues/926. lets stabilize this via staging please. otherwise others can not work on other packages in nixpkgs.
