From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use mkDefault on NIX_PATH to make it easier to override
Date: Mon, 04 Aug 2014 03:10:17 +0000
Message-ID: <3444.c51013892@nixpkgs.nixlore.dev>
In-Reply-To: <3444@nixpkgs.nixlore.dev>
References: <3444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3444#issuecomment-51013892
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally I'd expect setting `NIX_PATH` to include the default, not override it.
