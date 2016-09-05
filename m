From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove myEnvFun
Date: Mon, 05 Sep 2016 11:58:00 +0000
Message-ID: <18315.c244729895@nixpkgs.nixlore.dev>
In-Reply-To: <18315@nixpkgs.nixlore.dev>
References: <18315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18315#issuecomment-244729895
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't mind not having `myEnvFun` around. 

Am I correct that it doesn't set any additional environment variables, contrary to `nix-shell`? If true, then I would argue that `myEnvFun` can't yet be replaced by `nix-shell` until we get say a `nix use` which doesn't set any additional variables. Since I think this is how most people use `myEnvFun` and "misuse" `nix-shell`.
