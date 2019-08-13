From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dockerTools: document extraCommands, increase layers
Date: Tue, 13 Aug 2019 03:22:54 +0000
Message-ID: <66543.r274045206@nixpkgs.nixlore.dev>
In-Reply-To: <66543@nixpkgs.nixlore.dev>
References: <66543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66543#pullrequestreview-274045206
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

I know it's a common theme in nixpkgs that extraCommands is a (or part of a) script. However, for Docker, it's not readily apparent you're talking about that or actual "docker commands" like "EXPOSE 443" (Yes, that goes elsewhere, but the terms are similar)

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
