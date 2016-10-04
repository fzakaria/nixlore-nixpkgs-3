From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Tue, 04 Oct 2016 14:59:23 +0000
Message-ID: <10851.c251413902@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-251413902
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nicolas was kind enough to walk me through the details over several hours last Sunday. I've written up my understanding of the scheme here: https://theshortlog.com/2016/10/01/Nix-security-updates-update/

For me I think I'm missing the following pieces:
1. Explain what the output of the static analysis means, and how we can fix it
2. Add some docs how this can be used by end-users
3. A working demo

Other than that it's a mind-bender but it's a hard problem, and I couldn't come up with a simpler solution that fits into the constraints.
