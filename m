From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE5 starting slow on unstable
Date: Mon, 23 May 2016 08:15:43 +0000
Message-ID: <15632.c220914968@nixpkgs.nixlore.dev>
In-Reply-To: <15632@nixpkgs.nixlore.dev>
References: <15632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15632#issuecomment-220914968
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, bug 359611 seems to be it. I wonder if it can be some graphics related, what video card do you use?

I tested again building from cc41cb3. I seem to have same issue as you have, I can't see panels until 2-3 minutes, also things render slow. I tested changing rendering backend as Thomas suggested but this does not help. Eelco commited some updates for intel drivers, I will test again tomorrow if this is in the channel.
