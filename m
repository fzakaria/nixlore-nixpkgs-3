From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed: replace npm2nix with node2nix
Date: Wed, 08 Nov 2017 15:44:32 +0000
Message-ID: <31381.c342857640@nixpkgs.nixlore.dev>
In-Reply-To: <31381@nixpkgs.nixlore.dev>
References: <31381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31381#issuecomment-342857640
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While older Node.js versions don't come with a usable npm, all it would take to support them is a npm package (`npm install npm@latest`). Also, since it doesn't run scripts, I believe that `node_modules` fetched with `nodejs-8_x` package should be usable with any Node.js version.

This shouldn't be much of a problem, as 8.x is now the LTS branch: https://nodejs.org/en/download/
