From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: Speed up cross callHackage by using native source
Date: Wed, 02 Oct 2019 20:15:34 +0000
Message-ID: <70192.c537661288@nixpkgs.nixlore.dev>
In-Reply-To: <70192@nixpkgs.nixlore.dev>
References: <70192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70192#issuecomment-537661288
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's fine to merge directly to `master`. This code is not used inside of Nixpkgs itself, so the test builds that happen on `haskell-updates` are not going to generate any useful insights anyway.
