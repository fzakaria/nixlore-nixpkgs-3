From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Child Bash shells misbehave
Date: Sun, 23 Jul 2017 19:20:59 +0000
Message-ID: <27126.c317275670@nixpkgs.nixlore.dev>
In-Reply-To: <27126@nixpkgs.nixlore.dev>
References: <27126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27126#issuecomment-317275670
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, yeah, I fixed that typo.  No, I was not trying to imply we would conditionally switch between interactive and non-interactive Bash shells.  I was trying to imply that the non-interactive one isn't useful and should be removed or at least renamed to something like `bashNoReadline` so everyone gets a fully-functioning shell by default.
