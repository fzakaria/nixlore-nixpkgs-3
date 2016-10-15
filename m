From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell fails with "Argument list too long" for an npm package
Date: Sat, 15 Oct 2016 15:59:09 +0000
Message-ID: <19581.c253992909@nixpkgs.nixlore.dev>
In-Reply-To: <19581@nixpkgs.nixlore.dev>
References: <19581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19581#issuecomment-253992909
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be in `nix-shell` -- I think it doesn't respect `passAsFile`.
