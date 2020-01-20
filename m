From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-install` from the installation media unable to handle `builtins.fetchGit`
Date: Mon, 20 Jan 2020 20:55:33 +0000
Message-ID: <78127.c576427575@nixpkgs.nixlore.dev>
In-Reply-To: <78127@nixpkgs.nixlore.dev>
References: <78127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78127#issuecomment-576427575
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe we would have to install `git` to the installation media profiles.
I've actually noticed this also and it's a nuisance if you use `builtins.fetchGit`.
