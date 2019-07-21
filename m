From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Sun, 21 Jul 2019 00:18:57 +0000
Message-ID: <60788.c513508551@nixpkgs.nixlore.dev>
In-Reply-To: <60788@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#issuecomment-513508551
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in that case we definitely need an `extraEnv` and `extraEnvFile` option in the module to make it possible to specify other variables and possibly other secrets.
