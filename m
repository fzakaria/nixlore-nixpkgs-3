From: "musteresel" <musteresel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elinks does not detect spidermonkey
Date: Sun, 13 Oct 2019 00:53:51 +0000
Message-ID: <71063.c541374667@nixpkgs.nixlore.dev>
In-Reply-To: <71063@nixpkgs.nixlore.dev>
References: <71063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71063#issuecomment-541374667
X-GitHub-Login: musteresel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/7ee6674ec3975ed46a92b5232b0c0f7830a46ef1 is *not* the cause of this; building with nixpkgs set to the parent commit yields the same result.  This seems to be broken since a long time ...
