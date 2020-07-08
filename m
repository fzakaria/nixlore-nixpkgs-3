From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json2csv: init at 5.0.0
Date: Wed, 08 Jul 2020 12:24:55 +0000
Message-ID: <85115.c655486858@nixpkgs.nixlore.dev>
In-Reply-To: <85115@nixpkgs.nixlore.dev>
References: <85115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85115#issuecomment-655486858
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with / comfortable reviewing node packages. It seems weird that the two files `node-packages-v12.nix` and `node-packages-v13.nix` were created completely from scratch and didn't previously exist. There's probably something wrong.

@svanderburg, are you willing to review? (Identified with `git shortlog -n pkgs/development/node-packages/`).
