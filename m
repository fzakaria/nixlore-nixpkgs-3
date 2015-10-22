From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc has perl in closure
Date: Thu, 22 Oct 2015 15:36:04 +0000
Message-ID: <10541.c150264861@nixpkgs.nixlore.dev>
In-Reply-To: <10541@nixpkgs.nixlore.dev>
References: <10541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10541#issuecomment-150264861
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `ghc-split` is required, especially in Nixpkgs, because we use `--enable-split-objs` all over the place. I don't think that we can avoid `perl`.
