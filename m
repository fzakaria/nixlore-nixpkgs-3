From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.31.0 shared libs are bundled with jemalloc
Date: Mon, 21 Jan 2019 09:07:38 +0000
Message-ID: <54183.c455998211@nixpkgs.nixlore.dev>
In-Reply-To: <54183@nixpkgs.nixlore.dev>
References: <54183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54183#issuecomment-455998211
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with you, haven't really explained this issue clear enough. I suspect vendored jemalloc was built with `--disable-initial-exec-tls`, that's why I didn't hit this issue.
