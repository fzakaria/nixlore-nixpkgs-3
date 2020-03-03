From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gitlab: 12.7.6 -> 12.8.1
Date: Tue, 03 Mar 2020 19:43:45 +0000
Message-ID: <81556.c594132804@nixpkgs.nixlore.dev>
In-Reply-To: <81556@nixpkgs.nixlore.dev>
References: <81556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81556#issuecomment-594132804
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just added a fix for #79374. It touches the `bundlerEnv` code, but shouldn't affect any other packages than `gitaly` atm.

@GrahamcOfBorg test gitlab
