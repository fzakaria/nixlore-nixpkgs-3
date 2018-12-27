From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Thu, 27 Dec 2018 19:51:38 +0000
Message-ID: <52983.c450219021@nixpkgs.nixlore.dev>
In-Reply-To: <52983@nixpkgs.nixlore.dev>
References: <52983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52983#issuecomment-450219021
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to build lots of stuff locally but we were having issues on the Hydra machines. This is the error that happened on the last eval:

https://hydra.nixos.org/build/86006395

It most likely has to do with differences between macOS 10.12 and 10.14. If someone could reproduce that error & include the config.log that would be really helpful.
