From: "matthiaskrgr" <matthiaskrgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-cache: init at 0.3.4
Date: Fri, 21 Feb 2020 18:00:57 +0000
Message-ID: <77310.c589765378@nixpkgs.nixlore.dev>
In-Reply-To: <77310@nixpkgs.nixlore.dev>
References: <77310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77310#issuecomment-589765378
X-GitHub-Login: matthiaskrgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I [added](https://github.com/matthiaskrgr/cargo-cache/commit/54061c03a43602782e299113915789f4cecac3d5) the `offline_tests` feature now, so in git, or after next release, you should be able to run `cargo test --features offline_tests` in your sandboxed env!
