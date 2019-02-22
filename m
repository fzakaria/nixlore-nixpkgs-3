From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Rust cross compilation
Date: Fri, 22 Feb 2019 20:02:52 +0000
Message-ID: <50866.c466528486@nixpkgs.nixlore.dev>
In-Reply-To: <50866@nixpkgs.nixlore.dev>
References: <50866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50866#issuecomment-466528486
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

will do! I believe `pkgs.pkgsCross.aarch64-multiplatform.glibc` is broken on staging so I'm trying to bisect. i'll post a PR when i have some concrete information on what works or not
