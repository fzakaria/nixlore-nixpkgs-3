From: "kevinastock" <kevinastock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo: allow caller to override CARGO_HTTP_CAINFO
Date: Sun, 15 Mar 2020 23:46:24 +0000
Message-ID: <82496.c599282530@nixpkgs.nixlore.dev>
In-Reply-To: <82496@nixpkgs.nixlore.dev>
References: <82496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82496#issuecomment-599282530
X-GitHub-Login: kevinastock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 Sorry, I'm not sure I understand. Do you mean we should move the `wrapProgram` from here to where `cargo` is currently only inherited in `pkgs/development/compilers/rust/default.nix`?
