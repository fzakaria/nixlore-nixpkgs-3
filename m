From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Telegraf extraConfig is not recursively merged
Date: Sun, 17 Dec 2017 00:17:02 +0000
Message-ID: <32217.c352221519@nixpkgs.nixlore.dev>
In-Reply-To: <32217@nixpkgs.nixlore.dev>
References: <32217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32217#issuecomment-352221519
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this issue, i tried to have multiple extraConfig entries from different `imports` and only the first one applies.
