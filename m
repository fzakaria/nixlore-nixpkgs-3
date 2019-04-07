From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshot-qt: 2.4.3 -> 2.4.4
Date: Sun, 07 Apr 2019 21:48:43 +0000
Message-ID: <58734.r223603027@nixpkgs.nixlore.dev>
In-Reply-To: <58734@nixpkgs.nixlore.dev>
References: <58734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58734#pullrequestreview-223603027
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Startup fails with "Wrong version of libopenshot detected".
Requires libopenshot 0.2.3 (we have 0.2.2), so this needs a bump as well.
