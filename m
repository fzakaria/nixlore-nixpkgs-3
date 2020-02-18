From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mint: Pin to crystal 0.30 to fix build
Date: Tue, 18 Feb 2020 01:59:51 +0000
Message-ID: <80392.c587237612@nixpkgs.nixlore.dev>
In-Reply-To: <80392@nixpkgs.nixlore.dev>
References: <80392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80392#issuecomment-587237612
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out all (non-binary) crystal versions fail on Darwin, but only if the sandbox is enabled. So I think it's nothing to worry about, since it's disabled by default on Darwin, and I didn't see a quick fix for when it's enabled.
