From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: fix cross-compilation
Date: Thu, 29 Nov 2018 18:48:23 +0000
Message-ID: <51226.c442948320@nixpkgs.nixlore.dev>
In-Reply-To: <51226@nixpkgs.nixlore.dev>
References: <51226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51226#issuecomment-442948320
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, you probably won't need this is you use `buildPackages.llvm` and `buildPackages.buildPackages.llvm`. I do like the explicit target list though so we can make it a package option and then map that function over it.
