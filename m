From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] stdenv: support __structuredAttrs, opt-in per package
Date: Fri, 25 Jun 2021 11:22:48 +0000
Message-ID: <85042.c868429453@nixpkgs.nixlore.dev>
In-Reply-To: <85042@nixpkgs.nixlore.dev>
References: <85042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85042#issuecomment-868429453
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd prefer not to do this currently until the work on stdenv has been stabilised. Only yesterday I pushed more changes to that. Also nix-shell -A doesn't have support for strucutured-attrs builds, which I'm planning to look at in the next ~2 weeks. 

Has this been done yet?  Structured attrs are blocking the introduction of declarative wrappers, which are supposed to solve one of the major pains with packaging graphical applications: https://github.com/NixOS/nixpkgs/pull/83321#discussion_r397652024

> I don't think this makes any sense right now, sorry, maybe in 3-4 weeks

We have been waiting for years and packages are currently broken because we can't implement a solution without this. Can we *please* start to do something?
