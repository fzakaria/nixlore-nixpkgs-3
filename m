From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.tests.hibernate.x86_64-linux is failing in release-nixos-17.09
Date: Thu, 07 Sep 2017 02:03:53 +0000
Message-ID: <29054.c327661639@nixpkgs.nixlore.dev>
In-Reply-To: <29054@nixpkgs.nixlore.dev>
References: <29054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29054#issuecomment-327661639
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the test in 024b501907. `netcat` wants to have a `-q` param now...
Picked into `release-17.09` and `staging` since they both had the `netcat-openbsd` update.

Thanks for the investigation, just dug a little further into netcat :)
