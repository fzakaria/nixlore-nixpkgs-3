From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] misc pkgs: Clean up cross
Date: Wed, 06 Sep 2017 04:06:37 +0000
Message-ID: <29028.c327368678@nixpkgs.nixlore.dev>
In-Reply-To: <29028@nixpkgs.nixlore.dev>
References: <29028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29028#issuecomment-327368678
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why was there the need to pick any of this to 17.09?

My goal is to land https://github.com/NixOS/nixpkgs/pull/26805 for 17.09. I've been merging many PRs that page its way but are themselves far more minor changes. See https://github.com/NixOS/nixpkgs/projects/8 for my full road-map recently.

That said, @dezgeg, I'd like to apologize for this PR. While we've disagreed on various strategy for improving cross compilation, you just caught a bunch of changes that were plain mistakes in both our eyes.
