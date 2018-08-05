From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluez: use python3
Date: Sun, 05 Aug 2018 21:14:06 +0000
Message-ID: <44398.c410548472@nixpkgs.nixlore.dev>
In-Reply-To: <44398@nixpkgs.nixlore.dev>
References: <44398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44398#issuecomment-410548472
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 2 still gets pulled in because of the bluez dependency. Can you make bluez use Python 3 as well?
