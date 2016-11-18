From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Merge pull request #17145 from kalhauge/haskell_darwin_dyld"
Date: Fri, 18 Nov 2016 20:06:18 +0000
Message-ID: <20494.c261628962@nixpkgs.nixlore.dev>
In-Reply-To: <20494@nixpkgs.nixlore.dev>
References: <20494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20494#issuecomment-261628962
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'd love to have a completely pure darwin stdenv but it's not possible currently, there are too many impure frameworks. There's no good way to replace ImageIO without significant amounts of work
