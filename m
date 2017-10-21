From: "kquick" <kquick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multicompiler: add multicompiler package
Date: Sat, 21 Oct 2017 16:17:03 +0000
Message-ID: <30632.c338413846@nixpkgs.nixlore.dev>
In-Reply-To: <30632@nixpkgs.nixlore.dev>
References: <30632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30632#issuecomment-338413846
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please note that the checks fail due to the Travis timeout on the build job; building llvm+clang takes longer than Travis will allow, but I have built this successfully in a local sandbox... several times, unfortunately :-).
