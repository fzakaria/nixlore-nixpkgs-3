From: "reardencode" <reardencode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (Important) ib-tws: out of date
Date: Tue, 13 Oct 2020 14:19:29 +0000
Message-ID: <40784.c707771405@nixpkgs.nixlore.dev>
In-Reply-To: <40784@nixpkgs.nixlore.dev>
References: <40784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40784#issuecomment-707771405
X-GitHub-Login: reardencode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still important -- the existing package can no longer connect to Interactive Brokers. Looks like we need to update the package to extract the jar from a `.sh` install script instead of expecting it to be directly downloaded.
