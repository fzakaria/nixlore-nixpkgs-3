From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Find a solution to distribute `mongodb` despite its license restrictions
Date: Wed, 09 Sep 2020 09:24:12 +0000
Message-ID: <83433.c689442638@nixpkgs.nixlore.dev>
In-Reply-To: <83433@nixpkgs.nixlore.dev>
References: <83433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83433#issuecomment-689442638
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the work on this guys.

We're using MongoDB 4.2 where I currently work, and we'd like to use nix to manage dev environments and CI pipelines. I understand the issue with this new license and I'm not questioning it, but building from source takes a full hour on my machine, which is less than ideal and will become a real pain for CI, so here's my question:

Can we somehow easily setup our own cache?
