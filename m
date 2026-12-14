From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] teamviewer: update, fix teamviewerd startup
Date: Mon, 14 Dec 2026 17:40:13 +0000
Message-ID: <602385.r6336112802@nixpkgs.nixlore.dev>
In-Reply-To: <602385@nixpkgs.nixlore.dev>
References: <602385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602385#pullrequestreview-6336112802
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214174013.phPAaGEH28VIr3En-PIYKXLwoQjWqif0ea0t_yjTig4@z>

Changes requested.

Could you also move the teamvieweruri.desktop changes into a separate commit? They seem unrelated to the daemon startup regression test. Once these are fixed I think I can approve.
