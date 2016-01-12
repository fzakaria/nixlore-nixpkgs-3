From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update LLVM, unstable Rust and crate.io registry
Date: Tue, 12 Jan 2016 12:21:24 +0000
Message-ID: <12304.c170895122@nixpkgs.nixlore.dev>
In-Reply-To: <12304@nixpkgs.nixlore.dev>
References: <12304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12304#issuecomment-170895122
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works with 3.7.0 but I think let's push this into `staging` to avoid Rust double rebuild (with 3.7.0 on `master` and 3.7.1 when `staging` is merged). I'm going to pick this into `staging` in several days if no issues are found before...
