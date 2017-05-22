From: "shosti" <shosti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroku: 3.43.16 -> 6.6.14
Date: Mon, 22 May 2017 18:09:39 +0000
Message-ID: <25983.c303177241@nixpkgs.nixlore.dev>
In-Reply-To: <25983@nixpkgs.nixlore.dev>
References: <25983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25983#issuecomment-303177241
X-GitHub-Login: shosti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`node2nix` doesn't currently work for this because heroku has a hard dependency on node 7, and `node2nix` only makes nix files for node <= 6. Maybe this should wait until node2nix gets updated?
