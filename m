From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memo: 0.2 -> 0.4
Date: Thu, 17 May 2018 20:53:31 +0000
Message-ID: <40697.c390007914@nixpkgs.nixlore.dev>
In-Reply-To: <40697@nixpkgs.nixlore.dev>
References: <40697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40697#issuecomment-390007914
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new dependency on `pandoc` causes aarch64 build to fail (Haskell is currently broken on aarch64) and increases closure size.  You may want to consider making `pandoc` support optional.
