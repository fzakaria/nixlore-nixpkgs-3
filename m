From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmad: build on Darwin
Date: Tue, 31 Mar 2015 03:35:41 +0000
Message-ID: <7002.c87922196@nixpkgs.nixlore.dev>
In-Reply-To: <7002@nixpkgs.nixlore.dev>
References: <7002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7002#issuecomment-87922196
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I think it's better this way since it will force fewer rebuilds. If linux/gcc folks decide they want to just use `-O2` as well we can always remove the conditional :)
