From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unfree software is unintuitively hidden for new users
Date: Tue, 12 Feb 2019 06:05:16 +0000
Message-ID: <17126.c462628549@nixpkgs.nixlore.dev>
In-Reply-To: <17126@nixpkgs.nixlore.dev>
References: <17126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17126#issuecomment-462628549
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is a rational for disallowing by default unfree software. The issue is about discoverability where there is clearly room for improvement. Heck even for free software nix search won't return all results (like in haskellPackagesetc) `nix search haskellPackages.greenclip` or `nix search greenclip` returns nothing while the program is in nixpkgs.

@teto I take it there is a typo in your message. You contradict yourself. True: the issue is about discoverability. False: there is a rational[e] for disallowing by default unfree software.

Free software is a subset of all software. If the issue is about discoverability, then you would by default allow users to access all software.

Free software ∈ all software ∴ make all software default.
The main issues is selectivity. Open doors for your users and let them choose whether to be specific later on. There is zero harm in letting them have access to unfree software. Sure some people would *like* for people not to use unfree software, but that is not their call. They have to work on making free software an attractive option, not punishing people for needing unfree software. It's basic operant conditioning from psychology. You're not going to get more people to use NixOS if you make installing the OS a friggin obstacle course.
