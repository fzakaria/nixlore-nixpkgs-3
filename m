From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: only set __darwinAllowLocalNetworking on darwin
Date: Thu, 14 Feb 2019 22:22:31 +0000
Message-ID: <55779.r204001954@nixpkgs.nixlore.dev>
In-Reply-To: <55779@nixpkgs.nixlore.dev>
References: <55779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55779#pullrequestreview-204001954
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems okay to me. I think Nix should have a way to ignore these variables anyway, but patching it here makes sense.

Reviewed-by: matthewbauer <matthewbauer@users.noreply.github.com>
