From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttyplot: 1.2 -> 1.4
Date: Mon, 13 May 2019 09:55:21 +0000
Message-ID: <61442.c491756920@nixpkgs.nixlore.dev>
In-Reply-To: <61442@nixpkgs.nixlore.dev>
References: <61442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61442#issuecomment-491756920
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested with nix-review and then running this command from the examples:
`vmstat -n 1 | gawk '{ print 100-int($(NF-2)); fflush(); }' | ttyplot`
