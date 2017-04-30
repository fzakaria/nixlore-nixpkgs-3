From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Move printing of warnings out of nix-evaluation
Date: Sun, 30 Apr 2017 20:13:09 +0000
Message-ID: <23592.c298254075@nixpkgs.nixlore.dev>
In-Reply-To: <23592@nixpkgs.nixlore.dev>
References: <23592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23592#issuecomment-298254075
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c The main thing is that it prints the warnings when you _activate_ your system, e.g. with `nixos-rebuild switch`. Would this PR be more mergeable if I would remove the MOTD?

I'll open a new PR for the MOTD addition then.

/cc @grahamc what do you think about this ;)?
