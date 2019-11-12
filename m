From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: init at 1.6.0
Date: Tue, 12 Nov 2019 12:17:53 +0000
Message-ID: <73087.c552869661@nixpkgs.nixlore.dev>
In-Reply-To: <73087@nixpkgs.nixlore.dev>
References: <73087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73087#issuecomment-552869661
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Do you conceive a way to make sure the conflicts will always be resolved without making manual changes to the auto generated "Do not edit!" `node-packages-v##.nix` files? I tend to think there isn't a safe way to do it. Hence the only way this PR could be merged is if someone with merge rights will merge it as soon as it will be updated (by @MetaDark running once more `node2nix`)..
