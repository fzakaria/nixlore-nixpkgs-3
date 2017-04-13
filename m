From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP, don't merge] make-disk-image: change to be less VM-centric
Date: Thu, 13 Apr 2017 23:13:56 +0000
Message-ID: <21943.c294045093@nixpkgs.nixlore.dev>
In-Reply-To: <21943@nixpkgs.nixlore.dev>
References: <21943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21943#issuecomment-294045093
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Scenario: I want to enable somewhat seamless Linux Nix builds inside macOS by running a VM in the background

This has been on my back burner ever since I heard about xhyve (and my interest was subsequently renewed after Docker's HyperKit work). Sadly, I lack the bandwidth to take such a project on at the moment. Nonetheless, I'm a strong proponent for any work that gets us closer to achieving that goal. It would go a long ways towards making a case for Nix/OS adoption at `$EMPLOYER` (present and future), where Macs represent the lion's share of dev environments.
