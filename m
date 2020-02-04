From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Tue, 04 Feb 2020 22:22:02 +0000
Message-ID: <79115.c582144625@nixpkgs.nixlore.dev>
In-Reply-To: <79115@nixpkgs.nixlore.dev>
References: <79115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115#issuecomment-582144625
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we basically agree with removing
 - `firefoxPackages.firefox-esr-60`
 - `firefoxPackages.icecat-52`
 - `firefoxPackages.icecat` (possibly reintroduce once the upstream situation has improved)

In terms of the other remaining `-52` variant, I refer to my argument at https://github.com/NixOS/nixpkgs/pull/77507#issuecomment-582144134

To summarize: I think this PR greatly improves maintainability of the package.
