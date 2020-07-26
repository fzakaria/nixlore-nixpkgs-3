From: "robinp" <robinp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Puppeteer headless test have slightly different result depending on how nixos kvm test is triggered.
Date: Sun, 26 Jul 2020 07:57:05 +0000
Message-ID: <71181.c663955087@nixpkgs.nixlore.dev>
In-Reply-To: <71181@nixpkgs.nixlore.dev>
References: <71181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71181#issuecomment-663955087
X-GitHub-Login: robinp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An other difference to note: the nixos-test runs with network isolation, while starting the driver manually will have network access. Might make a difference.
