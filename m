From: "sjagoe" <sjagoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add grin package
Date: Sun, 08 Mar 2015 20:12:12 +0000
Message-ID: <6717.c77771404@nixpkgs.nixlore.dev>
In-Reply-To: <6717@nixpkgs.nixlore.dev>
References: <6717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6717#issuecomment-77771404
X-GitHub-Login: sjagoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have moved the call to `all-packages.nix` and the derivation to `tools/text/grin/default.nix` (based on where `gnugrep` is located). Is that the right thing to do?
