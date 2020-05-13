From: "jslight90" <jslight90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/logrotate: Add options for basic paths
Date: Wed, 13 May 2020 18:32:45 +0000
Message-ID: <87702.c628169963@nixpkgs.nixlore.dev>
In-Reply-To: <87702@nixpkgs.nixlore.dev>
References: <87702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87702#issuecomment-628169963
X-GitHub-Login: jslight90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Out of curiosity what motivated you to go with an attribute set over a list for options?

Formatting; In order to use the path as a key in the options.  I could also use `list or attrset`.
