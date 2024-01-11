From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage: found duplicate version of package
Date: Thu, 11 Jan 2024 04:22:30 +0000
Message-ID: <30742.c1886218679@nixpkgs.nixlore.dev>
In-Reply-To: <30742@nixpkgs.nixlore.dev>
References: <30742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30742#issuecomment-1886218679
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cargo's build itself works with `cargo vendor`, so we can use patched cargo.
