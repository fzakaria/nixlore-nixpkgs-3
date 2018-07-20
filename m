From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove myEnvFun
Date: Fri, 20 Jul 2018 19:03:30 +0000
Message-ID: <18315.c406698360@nixpkgs.nixlore.dev>
In-Reply-To: <18315@nixpkgs.nixlore.dev>
References: <18315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18315#issuecomment-406698360
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jwiegley well, `nix-shell` does what it needs to do, at least in my opinion. It's just that `nix-shell` is often also used for just running programs, something which it is not completely intended for, considering the hooks it runs.

`nix run` on the other *is* intended for starting up programs or environments.
