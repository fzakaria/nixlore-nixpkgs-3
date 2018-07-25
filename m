From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rshell: init at 0.0.14
Date: Wed, 25 Jul 2018 04:41:16 +0000
Message-ID: <43881.c407631251@nixpkgs.nixlore.dev>
In-Reply-To: <43881@nixpkgs.nixlore.dev>
References: <43881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43881#issuecomment-407631251
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you willing to add yourself as a maintainer of this package? To do this, first add yourself to the [maintainers list](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix) wither your GitHub username as the attr name, then add `maintainers = with maintainers; [ YOUR_GITHUB_USERNAME ];` to the meta attrset of the package.
