From: "lavoiesl" <lavoiesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build libgda on darwin due to itstool error
Date: Tue, 19 Nov 2019 14:51:39 +0000
Message-ID: <73762.c555542520@nixpkgs.nixlore.dev>
In-Reply-To: <73762@nixpkgs.nixlore.dev>
References: <73762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73762#issuecomment-555542520
X-GitHub-Login: lavoiesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `--without-help` to the configure flags fixes it since it skips the gda browser help generation.
