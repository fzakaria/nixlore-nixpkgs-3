From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system regularly freezing
Date: Mon, 03 Jun 2019 23:38:07 +0000
Message-ID: <61851.c498464557@nixpkgs.nixlore.dev>
In-Reply-To: <61851@nixpkgs.nixlore.dev>
References: <61851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61851#issuecomment-498464557
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, updating the kernel did not fix the problem. `5.1.5` seemed to do nothing while `5.1.6` broke the boot process.

I'll try to diff the boot logs for when the battery does vs doesn't work.
