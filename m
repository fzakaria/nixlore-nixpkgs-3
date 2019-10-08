From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Backport Rust 1.38 to 19.09
Date: Tue, 08 Oct 2019 22:07:36 +0000
Message-ID: <70735.c539724228@nixpkgs.nixlore.dev>
In-Reply-To: <70735@nixpkgs.nixlore.dev>
References: <70735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70735#issuecomment-539724228
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This, https://github.com/NixOS/nixpkgs/commit/02585db25bc4d5d623ce083b41f727c65709ad3f, is probably needed too, as librsvg `2.44.14` broke with the rust update.
