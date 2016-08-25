From: "palinek" <palinek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch Qt 5.4.1 to use XDG_CONFIG_DIRS in QSettings
Date: Thu, 25 Aug 2016 05:20:18 +0000
Message-ID: <7525.c242283504@nixpkgs.nixlore.dev>
In-Reply-To: <7525@nixpkgs.nixlore.dev>
References: <7525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7525#issuecomment-242283504
X-GitHub-Login: palinek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What would you think of marking the enums as deprecated and initializing the confFiles array to have at least 4 elements with reasonable values?

That would break the "new logic" as now the `confFile[0]` is considered the "main" one.
