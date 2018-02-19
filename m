From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.test.dockerTools: add more tests
Date: Mon, 19 Feb 2018 08:40:35 +0000
Message-ID: <35048.c366621072@nixpkgs.nixlore.dev>
In-Reply-To: <35048@nixpkgs.nixlore.dev>
References: <35048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35048#issuecomment-366621072
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Profpatsch <notifications@github.com> writes:

> I was hesitant to pull in a dependency like nginx just for this test; can we find a solution to test `runAsRoot` with less overhead?

I agree it would be better to have simple unit tests for each
features. But since the nginx test is already existing... I thought we
could start with it (it also tests the config file).

> It should suffice to just touch a file and then check inside the image, if that file is created by root.

+1

> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/35048#issuecomment-366439127
