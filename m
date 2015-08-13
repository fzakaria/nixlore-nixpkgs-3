From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnucash does not build
Date: Thu, 13 Aug 2015 12:11:51 +0000
Message-ID: <1533.c130645172@nixpkgs.nixlore.dev>
In-Reply-To: <1533@nixpkgs.nixlore.dev>
References: <1533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1533#issuecomment-130645172
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While investigating a similar issue, I've discovered that `webkitgtk2` provides `webkit-1.0.pc` -- we can update again now.
