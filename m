From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk 2.4: fixup build by using older icu again
Date: Sun, 22 Oct 2017 17:35:25 +0000
Message-ID: <30623.c338494926@nixpkgs.nixlore.dev>
In-Reply-To: <30623@nixpkgs.nixlore.dev>
References: <30623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30623#issuecomment-338494926
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right -- when it was removed as a dependency of `eclipse` (in 49ea0e27363e5ab5cb3b4e86f6531e799e43dabd), I noticed because it significantly degraded the usability of its javadoc browsing.  I tried updating to a newer version at that point, but it didn't work.  So I'm just preserving the status quo here.  :-/
