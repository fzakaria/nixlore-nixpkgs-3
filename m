From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.coc: init at 19.02.2019
Date: Wed, 20 Feb 2019 15:55:55 +0000
Message-ID: <56091.c465637224@nixpkgs.nixlore.dev>
In-Reply-To: <56091@nixpkgs.nixlore.dev>
References: <56091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56091#issuecomment-465637224
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobim the build requires the pulling of some NPM packages, which it cannot do, because it's sandboxed (I'm on NixOS). I generated the npm dependencies for the project with `node2nix` but I'm not sure how to include them to the `override.nix`. Any idea?
