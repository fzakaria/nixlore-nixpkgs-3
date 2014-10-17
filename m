From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make nix-modules available when defining user environments.
Date: Fri, 17 Oct 2014 20:47:02 +0000
Message-ID: <4493.c59573669@nixpkgs.nixlore.dev>
In-Reply-To: <4493@nixpkgs.nixlore.dev>
References: <4493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4493#issuecomment-59573669
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp, thank you very much for going to have a look at how to set up a nixuser environment! For me it's not urgent, so please take your time and finish your work on the nix/secret branch first.

With my last changes I already set up a top level directory named "nixuser", which is structured similar to "nixos". The content of the new directory "nixuser" is automatically made available to nixos as well. If you're happy with that approach, I could have a look at moving further modules from nixos to nixuser.
