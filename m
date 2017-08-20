From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus-1.5.14 hangs during build (lt-emoji-parser never finishes)
Date: Sun, 20 Aug 2017 13:58:04 +0000
Message-ID: <28404.c323586616@nixpkgs.nixlore.dev>
In-Reply-To: <28404@nixpkgs.nixlore.dev>
References: <28404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28404#issuecomment-323586616
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can backport 38625a8. I don't understand why the Node packages were updated on the release branch. I thought the purpose of the release branch was not making major version bumps. I will backport this if someone can explain our version policy to me.
