From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pugixml: Fix pkg-config file installation and use fetchFromGitHub [19.03]
Date: Tue, 05 Mar 2019 08:28:39 +0000
Message-ID: <56832.r210545037@nixpkgs.nixlore.dev>
In-Reply-To: <56832@nixpkgs.nixlore.dev>
References: <56832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56832#pullrequestreview-210545037
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've applied this to `release-19.03` and it was properly working for me, I've managed even to resume a transfer and session manager was working.

@tokudan Could you maybe start this with an empty `.config/filezilla`?

Reviewed-by: jokogr <jokogr@users.noreply.github.com>
