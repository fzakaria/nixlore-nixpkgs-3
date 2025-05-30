From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Fri, 30 May 2025 15:02:36 +0000
Message-ID: <61575.c2922640267@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-2922640267
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An entirely different approach would be to.. try to patch musl and add dlopen for libc.a. I think all the problems mentioned in https://www.openwall.com/lists/musl/2012/12/08/4 are about different versions of libraries clashing, but we can control that with Nix!

Now that's an interesting idea.
