From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impurity in boost build
Date: Thu, 08 Dec 2016 09:20:41 +0000
Message-ID: <20976.c265692460@nixpkgs.nixlore.dev>
In-Reply-To: <20976@nixpkgs.nixlore.dev>
References: <20976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20976#issuecomment-265692460
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, the issue disappears with `build-use-sandbox = true` in nix.conf. Perhaps it is a good idea to fix it regardless of sandboxing is used or not.
