From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ispc: llvm_4 -> llvm_6, fix luxcorerender
Date: Thu, 05 Jul 2018 14:22:03 +0000
Message-ID: <42977.c402738877@nixpkgs.nixlore.dev>
In-Reply-To: <42977@nixpkgs.nixlore.dev>
References: <42977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42977#issuecomment-402738877
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For posterity: looks like enabling the `::dump` methods bumps the output from 169M to 172M, which relatively tiny and IMO very much worth it (not just for ispc, but any user of LLVM, especially anyone debugging something using LLVM).
