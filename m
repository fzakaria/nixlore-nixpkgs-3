From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test/ipv6: Specify port in curl
Date: Sun, 16 Dec 2018 10:58:00 +0000
Message-ID: <51274.r185382725@nixpkgs.nixlore.dev>
In-Reply-To: <51274@nixpkgs.nixlore.dev>
References: <51274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51274#pullrequestreview-185382725
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, well I'd say I agree with aszlig, but it's certainly no strong opinion in my case.

The particular bug that broke it recently was perhaps considered not significant enough to block the small channel, but it _has_ been unblocked in the meantime and it seems unlikely it will occur again (in a similar-enough way to be resolved by this PR).
