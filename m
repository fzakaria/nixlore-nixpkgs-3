From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rename: drop system.nixos.{stateVersion, defaultChannel}
Date: Sat, 30 Mar 2019 22:24:20 +0000
Message-ID: <58596.c478294429@nixpkgs.nixlore.dev>
In-Reply-To: <58596@nixpkgs.nixlore.dev>
References: <58596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58596#issuecomment-478294429
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @lheckemann RM for 19.09, just in case, but it's probably fine to remove.

From memory it was because for a short while between 18.03 and 18.09, unstable users could have built a system with a now reverted change for the option name. For reference, it starts with good intentions in #39447
