From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: init at 1.6.0
Date: Wed, 13 Nov 2019 13:36:04 +0000
Message-ID: <73087.c553407027@nixpkgs.nixlore.dev>
In-Reply-To: <73087@nixpkgs.nixlore.dev>
References: <73087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73087#issuecomment-553407027
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam That definitely sounds simpler than what I was originally planning. I was thinking of parsing `node-packages.nix`. Although, the array style used in `node-packages-vXX.json` isn't part of the package.json specification: https://docs.npmjs.com/files/package.json. So it would probably have to be generated manually instead of through `npm install`.
