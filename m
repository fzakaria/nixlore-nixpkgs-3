From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meltdown and Spectre patches for NixOS
Date: Thu, 04 Jan 2018 02:59:13 +0000
Message-ID: <33414.c355187361@nixpkgs.nixlore.dev>
In-Reply-To: <33414@nixpkgs.nixlore.dev>
References: <33414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33414#issuecomment-355187361
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch for meltdown is called KPTI and should have been merged in kernel 4.15rc6 and backported to 4.14.11, which is in nixpkgs since 1e129a3f9934ae62b77475909f6812f2ac3ab51f.

It seems there are no patches for spectre yet. No single patch will mitigate this attack anyway.
