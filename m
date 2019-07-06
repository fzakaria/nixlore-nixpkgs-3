From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathoid: init at 0.7.2
Date: Sat, 06 Jul 2019 04:39:03 +0000
Message-ID: <64311.c508896498@nixpkgs.nixlore.dev>
In-Reply-To: <64311@nixpkgs.nixlore.dev>
References: <64311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64311#issuecomment-508896498
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

isn't it possible to just split into different commits the mathoid update from the rest  via `git add -p` for instance ? would make reverting this peculiar package easier or the node update easier. You may even not want to include the rest of node updates.
