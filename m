From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs: remove souper-2017-03-23
Date: Wed, 15 May 2019 00:12:33 +0000
Message-ID: <61509.c492455960@nixpkgs.nixlore.dev>
In-Reply-To: <61509@nixpkgs.nixlore.dev>
References: <61509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61509#issuecomment-492455960
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I'm not entirely knowledgeable on clang/llvm, I'm with @thoughtpolice in that we should get rid of old/unused/unmaintained software over time. Additionally we have a huge advantage with nixpkgs + hydra in that users are able to just use an older nixpkgs version and use hydra's builds, years after packages have been removed.
