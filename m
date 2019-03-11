From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: support h2c
Date: Mon, 11 Mar 2019 01:17:40 +0000
Message-ID: <55192.c471374688@nixpkgs.nixlore.dev>
In-Reply-To: <55192@nixpkgs.nixlore.dev>
References: <55192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55192#issuecomment-471374688
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, this commit breaks vhosts that serve content on port 80 and don't auto-redirect to port 443, including Let's Encrypt ACME auto-renewal. Please see #57324.
