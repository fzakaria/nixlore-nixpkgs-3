From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Mark ihaskell as broken. Closes #22047."
Date: Sat, 28 Jan 2017 08:34:23 +0000
Message-ID: <22200.c275835496@nixpkgs.nixlore.dev>
In-Reply-To: <22200@nixpkgs.nixlore.dev>
References: <22200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22200#issuecomment-275835496
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But even that won't work well, as it wouldn't be sensitive to `allowBroken` etc.  I think we should fix `buildEnv` in this respect.
