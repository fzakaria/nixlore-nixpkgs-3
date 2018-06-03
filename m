From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowsocks-libev: supports darwin
Date: Sun, 03 Jun 2018 20:35:34 +0000
Message-ID: <41421.r125407112@nixpkgs.nixlore.dev>
In-Reply-To: <41421@nixpkgs.nixlore.dev>
References: <41421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41421#pullrequestreview-125407112
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why this isn't set correctly by the build in the first place. It uses cmake and that should do this automatically.
