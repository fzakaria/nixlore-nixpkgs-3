From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_13: 1.13.6 -> 1.13.7, go_1_12: 1.12.15 -> 1.12.16
Date: Mon, 03 Feb 2020 05:55:31 +0000
Message-ID: <78991.c581250634@nixpkgs.nixlore.dev>
In-Reply-To: <78991@nixpkgs.nixlore.dev>
References: <78991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78991#issuecomment-581250634
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did another rebuild with the current master and there are the same issues.

* here is the bump for `editorconfig-checker` - https://github.com/NixOS/nixpkgs/pull/79145
* I'm pretty sure that python packages rebuild couldn't be broken by go bump, so, I believe this patch should be safe

@kalbasit I'm very new for NixOS, so, would appreciate it if you can share some ideas on the next steps or even if it's a blocker or not. thanks!
