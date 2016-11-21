From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "riak-cs: add to nixpkgs"
Date: Mon, 21 Nov 2016 09:24:15 +0000
Message-ID: <20595.c261886092@nixpkgs.nixlore.dev>
In-Reply-To: <20595@nixpkgs.nixlore.dev>
References: <20595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20595#issuecomment-261886092
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure this error is normal. Look at this: https://travis-ci.org/NixOS/nixpkgs/jobs/177520347#L776-L783 . It simply exits because the package wasn't meant to be built with an i686 machine. I can check as to why the machine is attempting a build with an i686 machine.
