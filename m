From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiProlog: openssl 1.0.2 -> openssl 1.1
Date: Mon, 09 Mar 2020 08:56:35 +0000
Message-ID: <82081.c596405478@nixpkgs.nixlore.dev>
In-Reply-To: <82081@nixpkgs.nixlore.dev>
References: <82081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82081#issuecomment-596405478
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the aarch64 problem when building docs might be just not handling too large make-parallelism well.  We do have at least one recent successful build: https://hydra.nixos.org/build/112550303
