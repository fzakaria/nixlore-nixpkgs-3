From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add optional Jupyter kernelspec options from the spec
Date: Fri, 26 Apr 2019 06:07:51 +0000
Message-ID: <55989.c486937709@nixpkgs.nixlore.dev>
In-Reply-To: <55989@nixpkgs.nixlore.dev>
References: <55989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55989#issuecomment-486937709
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh another ping on this since you mentioned being free on Thursday :).

I think it's as nice and simple as it can get, the remaining complexity is from converting Nix-style camel-case parameters to snake case. Anyway, it shouldn't break any existing code.
