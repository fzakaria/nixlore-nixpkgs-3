From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aspell: add all missing official dictionaries
Date: Sun, 17 Feb 2019 22:26:01 +0000
Message-ID: <53143.c464518524@nixpkgs.nixlore.dev>
In-Reply-To: <53143@nixpkgs.nixlore.dev>
References: <53143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53143#issuecomment-464518524
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should do it indeed!

Now, I've just noticed another issue: the `nix` executable interface is not stable yet, so we're not allowed to rely on it yet in `nixpkgs`.
