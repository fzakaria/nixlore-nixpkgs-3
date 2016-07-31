From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do we avoid issue & PR rot? (was: [Nix-dev] Too many open issues)
Date: Sun, 31 Jul 2016 23:55:36 +0000
Message-ID: <17407.c236464835@nixpkgs.nixlore.dev>
In-Reply-To: <17407@nixpkgs.nixlore.dev>
References: <17407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17407#issuecomment-236464835
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The real issue is lack of testing coverage. If all combinations were automatically tested, we wouldn't need so much time per PR.

It would be amazing if nix contributors could invoke Hydra inside a PR by comment something like `@Hydra, build this + release tests + testXYZ1 + testXYZ2` with Hydra responding with a URL containing the queued builds, the closure of what needs to get rebuilt, and the test results.
