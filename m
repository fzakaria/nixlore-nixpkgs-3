From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nix-run and myEnvRun
Date: Tue, 22 Oct 2013 20:17:40 +0000
Message-ID: <1019.c26841555@nixpkgs.nixlore.dev>
In-Reply-To: <1019@nixpkgs.nixlore.dev>
References: <1019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1019#issuecomment-26841555
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it doesn't do much more than `nix-build -A foo; ./result/bin/foo` (which I use a lot) I'm afraid I don't see the point in it. I never run `nix-env -i` for testing temporary stuff, I use nix-build and execute.
