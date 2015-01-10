From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove `rust=rustc` alias
Date: Sat, 10 Jan 2015 21:11:19 +0000
Message-ID: <5681.c69472130@nixpkgs.nixlore.dev>
In-Reply-To: <5681@nixpkgs.nixlore.dev>
References: <5681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5681#issuecomment-69472130
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, hadn't the override in Rust's `callPackage` invocation. I have tested that racer evaluates to a valid derivation this time.
