From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs does not evaluate
Date: Sat, 25 Nov 2017 07:34:44 +0000
Message-ID: <31884.c346924518@nixpkgs.nixlore.dev>
In-Reply-To: <31884@nixpkgs.nixlore.dev>
References: <31884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31884#issuecomment-346924518
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently it can help.  Hydra does evaluate all packages, so does `<nixpkgs/maintainers/scripts/rebuild-amount.sh>`, and neither experiences this problem.
