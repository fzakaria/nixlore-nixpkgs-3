From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs.dm-sonnet: 1.30 -> 1.33
Date: Wed, 26 Jun 2019 20:15:46 +0000
Message-ID: <63809.c506028163@nixpkgs.nixlore.dev>
In-Reply-To: <63809@nixpkgs.nixlore.dev>
References: <63809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63809#issuecomment-506028163
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how I could've missed `installFlags`, obvious in retrospect. You're right, I need to pass the flag during the wheel build and luckily that's possible. Fixed that.

Thank you for your help! I hope you'll have a nice vacation or wherever you're off to.
