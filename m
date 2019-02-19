From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus: support v2
Date: Tue, 19 Feb 2019 22:31:06 +0000
Message-ID: <56037.c465337954@nixpkgs.nixlore.dev>
In-Reply-To: <56037@nixpkgs.nixlore.dev>
References: <56037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56037#issuecomment-465337954
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the 1.x branch doesn't seem to be maintained upstream anymore and isn't available for download via the [official website](https://prometheus.io/download/) I'd say we remove 1.x support completely instead of making our module even more complex than it already is. People will lose their data. There is just no way around it.
