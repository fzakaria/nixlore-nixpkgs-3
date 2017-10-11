From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Rust] How to package crate without Cargo.lock
Date: Wed, 11 Oct 2017 21:01:47 +0000
Message-ID: <29981.c335947258@nixpkgs.nixlore.dev>
In-Reply-To: <29981@nixpkgs.nixlore.dev>
References: <29981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29981#issuecomment-335947258
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but this is a multi-crate project, it has a `Cargo.toml` for the whole workspace! Even when building locally, there is only _one_ `Cargo.lock` for all ~30 crates in this project, and it lives at the top-level directory of the project!
