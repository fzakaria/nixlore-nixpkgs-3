From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: fix kernel override logic
Date: Thu, 27 Oct 2016 00:29:54 +0000
Message-ID: <19855.c256514953@nixpkgs.nixlore.dev>
In-Reply-To: <19855@nixpkgs.nixlore.dev>
References: <19855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19855#issuecomment-256514953
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I'm still poking around trying to find what could be broken (you haven't mentioned _why_ anything would break). I'm a bit confused though: if I'm not mistaken, that code is hit when running the tests on Hydra in order to build the test VMs, but it looks like tests are still operating just fine: https://hydra.nixos.org/job/nixos/trunk-combined/tested#tabs-constituents
