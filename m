From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgcc_s is from bootstrap tools??
Date: Sun, 07 Jul 2019 18:44:12 +0000
Message-ID: <36947.c509021855@nixpkgs.nixlore.dev>
In-Reply-To: <36947@nixpkgs.nixlore.dev>
References: <36947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36947#issuecomment-509021855
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Randomly walking through issues, arrived here. Do I understand correctly that this problem got a workaround in 18.09, but still technically exists? And that the long term solution is along the lines of, "Programs should be finding [libgcc] from ${gcc.lib}/lib/libgcc.so", as mentioned in https://github.com/NixOS/nixpkgs/issues/36947#issuecomment-415248382 ?
