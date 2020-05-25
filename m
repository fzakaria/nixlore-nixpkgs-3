From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: rewrite in Rust
Date: Mon, 25 May 2020 08:15:43 +0000
Message-ID: <88517.c633443849@nixpkgs.nixlore.dev>
In-Reply-To: <88517@nixpkgs.nixlore.dev>
References: <88517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88517#issuecomment-633443849
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably just get rid of `command-not-found`. It only works if you use the nixpkgs/nixos channels, and channels are on their way out.
