From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build rustc{Beta,Unstable} on Hydra?
Date: Thu, 24 Nov 2016 16:27:32 +0000
Message-ID: <18111.c262812502@nixpkgs.nixlore.dev>
In-Reply-To: <18111@nixpkgs.nixlore.dev>
References: <18111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18111#issuecomment-262812502
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking a bit more about this I don't think it's a good idea to have `unstable` (and even `beta`) in `nixpkgs` anyway. While `beta` is rarely used (as unstable features are disabled there which is the primary cause for not using `stable`) `unstable` is updated too frequently for us to keep track. 

Better solutions for `unstable` exist (https://github.com/solson/rust-nightly-nix), so we should just get rid of `beta` and `unstable`.
