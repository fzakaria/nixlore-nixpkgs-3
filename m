From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CF: don't build swift-corefoundation anymore on Hydra
Date: Sat, 16 Nov 2019 16:44:44 +0000
Message-ID: <73501.c554653507@nixpkgs.nixlore.dev>
In-Reply-To: <73501@nixpkgs.nixlore.dev>
References: <73501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73501#issuecomment-554653507
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BUT, I don't think this PR helps as-is.  The problem of the breakage is that so many packages depend on this package ATM.
