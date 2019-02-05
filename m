From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urbit: 0.6.0 -> 0.7.1
Date: Tue, 05 Feb 2019 07:36:21 +0000
Message-ID: <55100.c460540300@nixpkgs.nixlore.dev>
In-Reply-To: <55100@nixpkgs.nixlore.dev>
References: <55100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55100#issuecomment-460540300
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bsima Usually we don't want to go break on one platform where it currently works. And usually we don't want to diverge the versions per platform.

But we usually try to see if upstream may have a patch or something that can be applied in the version in question so we can update the package and get on with it.

But from looking at the issue linked above it doesn't seem like upstream have made any statements other than putting labels on it...
