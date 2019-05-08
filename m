From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.28 -> 6.0.6
Date: Wed, 08 May 2019 14:01:36 +0000
Message-ID: <60943.c490497788@nixpkgs.nixlore.dev>
In-Reply-To: <60943@nixpkgs.nixlore.dev>
References: <60943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60943#issuecomment-490497788
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome work!

I'm not sure if we can get tests requiring nested kvm support enabled on hydra soon (might need a new feature flag), but this at least makes it possible for maintainers to run the tests manually.

Can we switch between "hardware virtualization, 64 bit guest" and "software virtualization, 32 bit guest" via some argument, similar to `enableUnfree`?

Did you open an issue in upstreams issue tracker about the broken software virtualization support?
