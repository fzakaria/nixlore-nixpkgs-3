From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Webpack-cli: init at 3.1.2
Date: Mon, 14 Jan 2019 08:23:58 +0000
Message-ID: <51324.c453928259@nixpkgs.nixlore.dev>
In-Reply-To: <51324@nixpkgs.nixlore.dev>
References: <51324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51324#issuecomment-453928259
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ln-nl I believe you need to set the `NODE_PATH` environment variable. In my default.nix, I have:

```
NODE_PATH="${nodePackages_10_x.webpack.out}/lib/node_modules";
```
