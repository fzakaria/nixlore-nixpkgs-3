From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add generated documentation for library functions
Date: Sun, 28 Oct 2018 15:32:41 +0000
Message-ID: <49275.c433715791@nixpkgs.nixlore.dev>
In-Reply-To: <49275@nixpkgs.nixlore.dev>
References: <49275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49275#issuecomment-433715791
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jD91mZM2 Awesome, thank you! Would you consider publishing the stable-compatible `rnix` and `arenatree` to crates.io?

It seems like `rustPlatform.buildRustPackage` chokes on git-dependencies and `carnix` chokes on Gitlab repositories (it shan't be easy!).

**Edit**: Nevermind, managed to patch `carnix` locally to work with the git repository.
