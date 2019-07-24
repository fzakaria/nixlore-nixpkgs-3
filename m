From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbindgen: Disable tests rather than abusing RUSTC_BOOTSTRAP
Date: Wed, 24 Jul 2019 06:34:43 +0000
Message-ID: <65303.c514500321@nixpkgs.nixlore.dev>
In-Reply-To: <65303@nixpkgs.nixlore.dev>
References: <65303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65303#issuecomment-514500321
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would running cargo build without `RUSTC_BOOTSTRAP=1` but running cargo test with it be acceptable ? This way the build artifacts are built with stable rust but we still run tests.
