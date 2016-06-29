From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System bricked on Amazon (malconfigured device)
Date: Wed, 29 Jun 2016 16:03:37 +0000
Message-ID: <16592.c229404112@nixpkgs.nixlore.dev>
In-Reply-To: <16592@nixpkgs.nixlore.dev>
References: <16592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16592#issuecomment-229404112
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: Amazon is using Xen as the blockdevice name `xvdb` indicates.

I have a Xen Pool. Maybe i find time to reproduce it. But i don't have an idea to fix it.

Have you tried not combining those too options or try the same configuration in VirtualBox?
