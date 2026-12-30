From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swiftPackages.swift-build: fix code signing on Darwin
Date: Wed, 30 Dec 2026 14:32:31 +0000
Message-ID: <609337.r6561701135@nixpkgs.nixlore.dev>
In-Reply-To: <609337@nixpkgs.nixlore.dev>
References: <609337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609337#pullrequestreview-6561701135
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. I eventually want to split `codesign_allocate` out of cctools to make it easier to build on Linux, but this is a good fix for Darwin today.

Reviewed-by: reckenrode <reckenrode@users.noreply.github.com>
