From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] syncthing: 0.12.9 -> 0.12.10
Date: Wed, 13 Jan 2016 14:11:18 +0000
Message-ID: <12013.c171301528@nixpkgs.nixlore.dev>
In-Reply-To: <12013@nixpkgs.nixlore.dev>
References: <12013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12013#issuecomment-171301528
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pond fails to build anyway because net with go 1.4 fails to build

This commit at least makes net usable on 1.4
