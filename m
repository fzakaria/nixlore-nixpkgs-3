From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inclusion of tests in Python package installations is causing collisions
Date: Fri, 15 Jan 2021 15:34:13 +0000
Message-ID: <81482.c761011548@nixpkgs.nixlore.dev>
In-Reply-To: <81482@nixpkgs.nixlore.dev>
References: <81482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81482#issuecomment-761011548
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would create a new one. Ideally we would have a way nix-friendly way to remove modules that shouldn't be installed. In this case, `examples` should not be getting exported.
