From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.14-3.14.11-doc (html_search_scorer path resolved against CWD, not Doc/)
Date: Fri, 25 Dec 2026 16:08:19 +0000
Message-ID: <607229.c8070705845@nixpkgs.nixlore.dev>
In-Reply-To: <607229@nixpkgs.nixlore.dev>
References: <607229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607229#issuecomment-8070705845
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/607275 applies the workaround, and https://github.com/NixOS/nixpkgs/pull/607264 is probably the better long-term fix (but might need a staging cycle due to the amount of rebuilds)
