From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackage.ppx_import: init at 1.1
Date: Sat, 05 Nov 2016 16:36:14 +0000
Message-ID: <20164.c258623015@nixpkgs.nixlore.dev>
In-Reply-To: <20164@nixpkgs.nixlore.dev>
References: <20164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20164#issuecomment-258623015
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl you wrote about propagation. One quick question: When is it necessary to propagate a dependency in `ocamlPackages`? To me it has the potential to cause _a lot_ of build nightmares…
