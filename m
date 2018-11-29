From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: fix cross-compilation
Date: Thu, 29 Nov 2018 18:51:39 +0000
Message-ID: <51226.c442949519@nixpkgs.nixlore.dev>
In-Reply-To: <51226@nixpkgs.nixlore.dev>
References: <51226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51226#issuecomment-442949519
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericson2314 should we change "family" to use the capitalized version? Since we use LLVM as a basis for ```lib/systems/```, it seems like we should keep them as close as possible to what LLVM accepts.
