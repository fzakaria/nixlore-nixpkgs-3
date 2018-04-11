From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel can't find ar
Date: Wed, 11 Apr 2018 13:34:49 +0000
Message-ID: <38471.c380453663@nixpkgs.nixlore.dev>
In-Reply-To: <38471@nixpkgs.nixlore.dev>
References: <38471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38471#issuecomment-380453663
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@boothead Have you tried adding it to `makeBinPath` in `installPhase`?

I cannot reproduce this too on a system with `binutils` installed system-wide.`
