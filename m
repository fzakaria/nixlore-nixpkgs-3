From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mono build broken
Date: Thu, 13 Feb 2020 19:52:19 +0000
Message-ID: <79841.c585941919@nixpkgs.nixlore.dev>
In-Reply-To: <79841@nixpkgs.nixlore.dev>
References: <79841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79841#issuecomment-585941919
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, apparently 7fea9df027243c69a4d067af7bbd4cccfaf20266 (@Ma27) was (effectively) reverted in 531a48ebdb333b65f0de11c9622ade19f2962990 (@FRidh), which seems to be the cause of breakage. So (re-)applying 7fea9df027243c69a4d067af7bbd4cccfaf20266 seems like a solution to this.

I will open a PR for that.
