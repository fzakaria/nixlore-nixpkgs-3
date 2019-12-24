From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.wrapPython: fix makeWrapperArgs
Date: Tue, 24 Dec 2019 21:08:37 +0000
Message-ID: <76283.r336271526@nixpkgs.nixlore.dev>
In-Reply-To: <76283@nixpkgs.nixlore.dev>
References: <76283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76283#pullrequestreview-336271526
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This change LGTM, but the larger issues needs a fix in `wrapGAppsHook`
(and honestly a slight rewrite :smile: )

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
