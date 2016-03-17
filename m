From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: command-not-found requirements aren't documented
Date: Thu, 17 Mar 2016 02:51:26 +0000
Message-ID: <12044.c197666300@nixpkgs.nixlore.dev>
In-Reply-To: <12044@nixpkgs.nixlore.dev>
References: <12044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12044#issuecomment-197666300
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't appear `nix-channel` creates `programs.sqlite`. In fact, after greping in `nixpkgs`, `nix` and `hydra`, I don't see where `programs.sqlite` is ever created... I'm pretty stumped.
