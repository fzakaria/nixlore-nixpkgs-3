From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust{Beta,Unstable} is outdated
Date: Wed, 27 Jul 2016 18:50:45 +0000
Message-ID: <17097.c235682902@nixpkgs.nixlore.dev>
In-Reply-To: <17097@nixpkgs.nixlore.dev>
References: <17097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17097#issuecomment-235682902
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR above fixes `rustBeta` but fails for `rustUnstable` as the `tcp-stress-test.rs` fails. I'm not yet sure if this is an upstream issue or not.
