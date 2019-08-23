From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Services depending on `keys.target` can cause hanging boots on NixOS containers
Date: Fri, 23 Aug 2019 15:09:59 +0000
Message-ID: <67265.c524352105@nixpkgs.nixlore.dev>
In-Reply-To: <67265@nixpkgs.nixlore.dev>
References: <67265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67265#issuecomment-524352105
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback! I'll open a PR tomorrow which removes the dependencies to `keys.target` from modules in `<nixpkgs/nixos>`.

However I'd keep this issue open after that until we've discussed whether `keys.target` should be declared in a module in NixOps.
