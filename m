From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gettext fails to build on osx 10.10 during stdenv-darwin-boot-*
Date: Mon, 16 Mar 2015 17:13:30 +0000
Message-ID: <6596.c81815050@nixpkgs.nixlore.dev>
In-Reply-To: <6596@nixpkgs.nixlore.dev>
References: <6596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6596#issuecomment-81815050
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yiding That commit is indeed the source of the issue, but we've since fixed it in master. Can you verify that the current master builds for you?
