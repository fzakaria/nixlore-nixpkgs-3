From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pydf: init at 12
Date: Thu, 25 Apr 2019 22:39:56 +0000
Message-ID: <60236.r230916561@nixpkgs.nixlore.dev>
In-Reply-To: <60236@nixpkgs.nixlore.dev>
References: <60236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60236#pullrequestreview-230916561
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at some other examples of Python code, it looks like fetchPypi comes from python3Packages, and not the general function definition -- I think these changes should do the trick. Give it a try and test locally with `nix-build ./path/to/nixpgks/checkout -A pydf` ?
