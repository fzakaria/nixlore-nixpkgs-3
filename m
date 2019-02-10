From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cocoapods: 1.5.3 -> 1.6.0
Date: Sun, 10 Feb 2019 21:42:58 +0000
Message-ID: <55471.c462177107@nixpkgs.nixlore.dev>
In-Reply-To: <55471@nixpkgs.nixlore.dev>
References: <55471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55471#issuecomment-462177107
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The modified `update` script doesn't touch `~/.gem` so it shouldn't be deleting it.
