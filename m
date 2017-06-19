From: "forficate" <forficate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crashplan: refactor allowing local version bumping with overrideAttrs
Date: Mon, 19 Jun 2017 00:11:34 +0000
Message-ID: <26666.c309312206@nixpkgs.nixlore.dev>
In-Reply-To: <26666@nixpkgs.nixlore.dev>
References: <26666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26666#issuecomment-309312206
X-GitHub-Login: forficate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes that works. A user can override the `version` and `src` attributes to bump the version manually if needed, ie to 4.8.3.
