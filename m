From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: Enable X86_AMD_PLATFORM_DEVICE (19.09 backport)
Date: Thu, 12 Sep 2019 18:17:45 +0000
Message-ID: <68589.c530944318@nixpkgs.nixlore.dev>
In-Reply-To: <68589@nixpkgs.nixlore.dev>
References: <68589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68589#issuecomment-530944318
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have backported it directly, rather than using the PR. Weird, I thought I looked at it and it was already in, must have been another PR.

[release-19.09 c6437d7e979] kernel: Enable X86_AMD_PLATFORM_DEVICE
 Date: Mon Sep 9 00:22:27 2019 +1000
 1 file changed, 2 insertions(+)

A friendly tip for future contributions, when making a backport, [we cherry-pick with `-xe`](https://nixos.org/nixpkgs/manual/#submitting-changes-stable-release-branches).

Thanks!
