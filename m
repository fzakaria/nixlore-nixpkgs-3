From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dovecot on aarch64-darwin, clang 23.1.7 hangs compiling src/lib-json/test-json-generator.c
Date: Mon, 28 Dec 2026 08:02:55 +0000
Message-ID: <608299.c8143658363@nixpkgs.nixlore.dev>
In-Reply-To: <608299@nixpkgs.nixlore.dev>
References: <608299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608299#issuecomment-8143658363
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228080255.3wnnMRMKYko3wDQasTlIZx3s5ftc7SGcgp9xlx_8Rvw@z>

Can you try compilation with clang 24? I think we currently have it packaged, maybe under llvmPackages_24?
