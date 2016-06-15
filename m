From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redshift service cannot access the display (with workaround)
Date: Wed, 15 Jun 2016 14:27:04 +0000
Message-ID: <14882.c226203981@nixpkgs.nixlore.dev>
In-Reply-To: <14882@nixpkgs.nixlore.dev>
References: <14882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14882#issuecomment-226203981
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the fix!

However when upgrading from system service to user service for Redshift, the system service seems to be still running and keeps spamming logs with the same error, while the user service also runs successfully.

I can't find a way to stop the system service since systemd don't "know" anymore about it (even though it's constantly trying to restart it).

I'd rather avoid rebooting the computer, but maybe it's the only solution?

Thanks!
