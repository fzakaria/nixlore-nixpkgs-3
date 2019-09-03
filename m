From: "JosephLucas" <JosephLucas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vulkan and vulkan-headers are out of sync
Date: Tue, 03 Sep 2019 14:54:28 +0000
Message-ID: <67919.c527495186@nixpkgs.nixlore.dev>
In-Reply-To: <67919@nixpkgs.nixlore.dev>
References: <67919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67919#issuecomment-527495186
X-GitHub-Login: JosephLucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @JosephLucas that's because the channel has not been updated yet. There are a bunch of aborted tests blocking progress. https://hydra.nixos.org/job/nixos/trunk-combined/tested#tabs-constituents

Would it be a solution to use unstable-small channel in such a case ? Doing so would enable the small binary cache. At first sight cloning nixpkgs and building last versions from source seems less optimal. Didn't try myself yet since my network is not good where I'm right now. I will try tonight if the builds of the unstable channel are still not passing.
