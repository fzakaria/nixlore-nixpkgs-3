From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Rust platform improvements
Date: Sat, 10 Mar 2018 22:31:18 +0000
Message-ID: <34034.c372072326@nixpkgs.nixlore.dev>
In-Reply-To: <34034@nixpkgs.nixlore.dev>
References: <34034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34034#issuecomment-372072326
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ralith you can just grep for `git =` whatever `cargo-vendor` outputs. Even if the syntax changes we can simply upgrade the check without breaking anything.
