From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove myEnvFun
Date: Thu, 19 Jul 2018 16:09:19 +0000
Message-ID: <18315.c406331164@nixpkgs.nixlore.dev>
In-Reply-To: <18315@nixpkgs.nixlore.dev>
References: <18315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18315#issuecomment-406331164
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will say that right now, even though I'm using nix-shell far more than not now, my biggest blocker is the seemingly unpredictable nature of its dependence on the Internet.  The beauty of `myEnvFun` lies in avoiding the case of wanting to work while on the plane, but getting stuck because nix-shell wants the Internet and I don't have it.
