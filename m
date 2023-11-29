From: "seh" <seh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel fails to execute in a project containing a .bazelversion file
Date: Wed, 29 Nov 2023 15:21:44 +0000
Message-ID: <80950.c1832103994@nixpkgs.nixlore.dev>
In-Reply-To: <80950@nixpkgs.nixlore.dev>
References: <80950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80950#issuecomment-1832103994
X-GitHub-Login: seh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I appreciate your point that if we're using Nix already, we could use it to choose the Bazel version directly. However, I don't know how to do that. I see that there are both "bazel_5" and "bazel_6" packages, per your earlier example (though _search.nixos.org_ doesn't find them). Is there a technique to specify the exact version down to the patch release number?

That _nix-shell_ invocation is very nice, too. Thank you for that.
