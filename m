From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: use systemd tmpfiles instead of preStart
Date: Sat, 25 Jan 2020 12:04:17 +0000
Message-ID: <78419.c578400834@nixpkgs.nixlore.dev>
In-Reply-To: <78419@nixpkgs.nixlore.dev>
References: <78419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78419#issuecomment-578400834
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is anything ever written to `${stateDir}/webapp`? Maybe we should make the permissions on that `0500` to ensure it remains pure? :thinking: if that would work...

What do you think about that?
