From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix darwin build on hydra
Date: Sun, 29 Jul 2018 11:56:02 +0000
Message-ID: <44181.c408671315@nixpkgs.nixlore.dev>
In-Reply-To: <44181@nixpkgs.nixlore.dev>
References: <44181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44181#issuecomment-408671315
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found out I misunderstood the purpose of the absolute paths in `CROSSTOOL`, they're just defaults. Also found out about `BAZEL_USE_CPP_ONLY_TOOLCHAIN` which disables the whole xcode locator part.
