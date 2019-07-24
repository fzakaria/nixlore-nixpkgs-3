From: "SimonSapin" <SimonSapin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbindgen: Disable tests rather than abusing RUSTC_BOOTSTRAP
Date: Wed, 24 Jul 2019 14:00:19 +0000
Message-ID: <65303.c514644447@nixpkgs.nixlore.dev>
In-Reply-To: <65303@nixpkgs.nixlore.dev>
References: <65303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65303#issuecomment-514644447
X-GitHub-Login: SimonSapin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir When passing a `--` argument to `cargo test`, the rest of the arguments are passed through to the test executable. So yes it’s possible to add runtime flags to the test suite. I’m not planning to work on that though.
