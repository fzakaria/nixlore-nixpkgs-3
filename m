From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rust: 1.100.0 -> 1.101.0
Date: Wed, 23 Dec 2026 22:53:34 +0000
Message-ID: <606683.c8011996961@nixpkgs.nixlore.dev>
In-Reply-To: <606683@nixpkgs.nixlore.dev>
References: <606683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606683#issuecomment-8011996961
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223225334.AiXNDGOMdSgjbX1jRlfQJyX5Hfbvj5T7WOeqVmoHKJg@z>

See https://github.com/rust-lang/rust/issues/168136. In theory we can just stop bootstrap from documenting bpfel on aarch64 but that's cursed :( so I'd rather have the Rust folks take a peek first to fix the underlying issue (whether it's in bootstrap, libs, or rustdoc).
