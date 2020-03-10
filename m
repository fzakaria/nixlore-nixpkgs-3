From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Node2nix: switch to community-maintained fork
Date: Tue, 10 Mar 2020 20:57:48 +0000
Message-ID: <82228.c597311030@nixpkgs.nixlore.dev>
In-Reply-To: <82228@nixpkgs.nixlore.dev>
References: <82228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82228#issuecomment-597311030
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this PR and was able to successfully (re)-generate the packageset. Thanks!

@svanderburg thanks for the feedback, and all the work you put into node2nix. It's important to sometimes take a step back, especially if more important private stuff comes up.

For maintainability, and to decrease the bus-factor I still think moving over `node2nix` to the `nix-community` project sounds like a good idea, especially as it's used for the nixpkgs tooling.

Do you have any strong reservations against doing so, and moving development to there?
