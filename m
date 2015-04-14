From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh.listenAddresses cause an infinite recursion
Date: Tue, 14 Apr 2015 22:02:48 +0000
Message-ID: <7354.c93083662@nixpkgs.nixlore.dev>
In-Reply-To: <7354@nixpkgs.nixlore.dev>
References: <7354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7354#issuecomment-93083662
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I guess the mentioned PR is bigger regression than I thought. It seems to break almost any common config out there.

I don't think so, at least hydra VM tests in addition to many other configuration files are working fine.
I will fix it as soon as I find some time to do it. (hopefully this week)

Sorry for the delay.
