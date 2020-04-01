From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos: default `environment.homeBinInPath` to false"
Date: Wed, 01 Apr 2020 19:34:19 +0000
Message-ID: <83881.c607448916@nixpkgs.nixlore.dev>
In-Reply-To: <83881@nixpkgs.nixlore.dev>
References: <83881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83881#issuecomment-607448916
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opting for `~/bin` to be in PATH simply because it has always been that way isn't very convincing to me. Why isn't _now_ the right time to do the right thing in this regard? There aren't currently any rules regarding a stable API or anything like that which would prevent this change (?).

**TL;DR**: I'd prefer for this to *not* be merged. Not having `~/bin` in PATH sounds more desirable to me.
