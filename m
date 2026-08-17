From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json2csv: init at 5.0.0
Date: Mon, 17 Aug 2026 09:23:21 +0000
Message-ID: <85115.c5314199891@nixpkgs.nixlore.dev>
In-Reply-To: <85115@nixpkgs.nixlore.dev>
References: <85115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85115#issuecomment-5314199891
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs/development/node-packages` no longer exists in nixpkgs. Additionally, json2csv moved hands after 5.x and doesn't seem to be particularly active (a good number of commits in the last year are just version bumps and/or slop machine driven maintenance)

Probably would be best suited to making a new package following modern contribution guidelines (eg. pkgs/by-name)
