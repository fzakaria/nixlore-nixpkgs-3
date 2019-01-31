From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: support overriding experimental targets
Date: Thu, 31 Jan 2019 16:13:24 +0000
Message-ID: <54995.c459403649@nixpkgs.nixlore.dev>
In-Reply-To: <54995@nixpkgs.nixlore.dev>
References: <54995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54995#issuecomment-459403649
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, `llvmBackendList` was dropped in d6f401e132ebc9083c64dc2d7a7574344c49a9c9 which is part of my confusion (#53941).  Resolving this should be done before merging, otherwise it'll fall to whoever tries to merge staging/master next and that's no good :).
