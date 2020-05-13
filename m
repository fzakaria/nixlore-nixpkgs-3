From: "jslight90" <jslight90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/logrotate: Add options for basic paths
Date: Wed, 13 May 2020 19:16:53 +0000
Message-ID: <87702.c628192667@nixpkgs.nixlore.dev>
In-Reply-To: <87702@nixpkgs.nixlore.dev>
References: <87702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87702#issuecomment-628192667
X-GitHub-Login: jslight90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You're good with giving up control over sort order? I can't recall if that would be important at all... 🤔

I changed `attrsOf` to `loaOf` in case order was important.
