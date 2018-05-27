From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging stabilization
Date: Sun, 27 May 2018 22:21:01 +0000
Message-ID: <41138.c392381368@nixpkgs.nixlore.dev>
In-Reply-To: <41138@nixpkgs.nixlore.dev>
References: <41138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41138#issuecomment-392381368
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rustc currently fails in process::tests::test_inherit_env

Do we have non-ascii environment variables in the nix build?
https://github.com/rust-lang/rust/issues/40171
