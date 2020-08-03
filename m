From: "IslandUsurper" <IslandUsurper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP lbry: init at 0.44.0
Date: Mon, 03 Aug 2020 13:20:04 +0000
Message-ID: <85769.c668018682@nixpkgs.nixlore.dev>
In-Reply-To: <85769@nixpkgs.nixlore.dev>
References: <85769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85769#issuecomment-668018682
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've gotten further now. ([Gist](https://gist.github.com/IslandUsurper/7874eb7b0e8d7568504402b4a6e43b01)) I followed the example of Slack in nixpkgs, another Electron app built from a .deb, and the app _runs_, but not well. For some reason it won't open the wallet headers I already had on my system before I switched to NixOS (which is why I'm keen on getting it in nixpkgs).
