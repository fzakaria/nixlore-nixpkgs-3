From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/testing: add Rewind VM as a test driver
Date: Fri, 25 Dec 2026 22:39:21 +0000
Message-ID: <606353.c8078142622@nixpkgs.nixlore.dev>
In-Reply-To: <606353@nixpkgs.nixlore.dev>
References: <606353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606353#issuecomment-8078142622
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 i've published [a flake](https://github.com/KiaraGrouwstra/nixos-test-rewind) to get people going, prior to availability in nixpkgs, tho it involves a patch for the python changes.

now, the commits may be reviewable in isolation as well, if one part is deemed more suited already than another.
(while i'm not sure what raito did on the refactor, the second commit here does some of that for parts relevant here as well, if that helps.)
