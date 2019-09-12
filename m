From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnsmasq: add an option to log DNS queries
Date: Thu, 12 Sep 2019 12:11:35 +0000
Message-ID: <68431.c530796865@nixpkgs.nixlore.dev>
In-Reply-To: <68431@nixpkgs.nixlore.dev>
References: <68431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68431#issuecomment-530796865
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't need an extra option — you can add `log-queries` to `services.dnsmasq.extraConfig` for this already.
