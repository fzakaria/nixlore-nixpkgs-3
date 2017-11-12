From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager-l2tp: 1.2.4 -> 1.2.8
Date: Sun, 12 Nov 2017 13:49:38 +0000
Message-ID: <31506.c343738615@nixpkgs.nixlore.dev>
In-Reply-To: <31506@nixpkgs.nixlore.dev>
References: <31506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31506#issuecomment-343738615
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use l2tp but I think setting up a server is just a matter of `services.xl2tpd.enable = true` + editing `/etc/xl2tpd/ppp/chap-secrets`.
