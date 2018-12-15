From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test/ipv6: Specify port in curl
Date: Sat, 15 Dec 2018 09:33:30 +0000
Message-ID: <51274.c447553855@nixpkgs.nixlore.dev>
In-Reply-To: <51274@nixpkgs.nixlore.dev>
References: <51274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51274#issuecomment-447553855
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig I agree that it is a good thing that the test caught a bug (albeit unexpectedly), but even nixos-unstable-small channel updates were delayed due to this failure, at least for a week if I recall correctly.

(Off-topic: is there a way to show complete history, e.g. https://hydra.nixos.org/job/nixos/unstable-small/tested#tabs-constituents show only the last builds).

I also agree with you that adding the assertion would be racy, no need to have it on this test.

If the majority still wants to test curl functionality, I will be in favor of closing this PR.
