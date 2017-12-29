From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: 1.21.0 -> 1.22.1
Date: Fri, 29 Dec 2017 07:00:51 +0000
Message-ID: <31982.c354407123@nixpkgs.nixlore.dev>
In-Reply-To: <31982@nixpkgs.nixlore.dev>
References: <31982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31982#issuecomment-354407123
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rust 1.21.0 has one test that occasionally fails on darwin (`run-make/issue-26092`: https://hydra.nixos.org/job/nixpkgs/trunk/rustc.x86_64-darwin/all). Rust 1.22.1 has three failing tests and IIRC at least two of them always fail on darwin (`run-make/issue-26092` is not one of the three).
