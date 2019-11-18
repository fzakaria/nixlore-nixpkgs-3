From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: add support for armv6l-linux and armv7l-linux
Date: Mon, 18 Nov 2019 22:02:35 +0000
Message-ID: <73472.c555229821@nixpkgs.nixlore.dev>
In-Reply-To: <73472@nixpkgs.nixlore.dev>
References: <73472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73472#issuecomment-555229821
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.39.0 does not build on armv6l or armv7l due to https://github.com/rust-lang/rust/issues/62896/. I was able to successfully build 1.38.0 for armv6l.
