From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: add 64 bit build and module
Date: Tue, 28 Apr 2015 16:49:22 +0000
Message-ID: <7604.c97134841@nixpkgs.nixlore.dev>
In-Reply-To: <7604@nixpkgs.nixlore.dev>
References: <7604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7604#issuecomment-97134841
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see what you mean. Consider my use case with `wineasio`: Right now, I need to set a `WINEDLLPATH` to use it. I had a mind to set up the `WINEDLLPATH` in the module.

Now that you said it, I'm thinking whether that stuff could be done with pure nixpkgs config.
But that creates a bootstrapping problem between `wine` and `wineasio`. How would I solve that?
