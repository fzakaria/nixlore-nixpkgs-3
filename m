From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages.dat :init at 13.13.1
Date: Tue, 17 Dec 2019 21:56:46 +0000
Message-ID: <75832.r333606090@nixpkgs.nixlore.dev>
In-Reply-To: <75832@nixpkgs.nixlore.dev>
References: <75832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75832#pullrequestreview-333606090
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I were you I'd avoid committing the changes to `node-packages-v10.nix` and `node-packages-v12.nix` since you're not trying to modify those package sets.
