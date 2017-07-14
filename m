From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Support High Sierra on Darwin
Date: Fri, 14 Jul 2017 05:01:18 +0000
Message-ID: <27318.c315270424@nixpkgs.nixlore.dev>
In-Reply-To: <27318@nixpkgs.nixlore.dev>
References: <27318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27318#issuecomment-315270424
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jhenahan I think you should be able to add https://github.com/copumpkin/nixpkgs/archive/darwin-high-sierra.tar.gz as your nixpkgs channel! If that doesn't work, you can just git clone, check out this revision, then repoint `/.nix-defexpr` at that clone.
