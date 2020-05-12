From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: 4.9.1 -> 4.9.2
Date: Tue, 12 May 2020 05:31:59 +0000
Message-ID: <84606.c627118435@nixpkgs.nixlore.dev>
In-Reply-To: <84606@nixpkgs.nixlore.dev>
References: <84606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84606#issuecomment-627118435
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with on nixos unstable with:
`nix run -I nixpkgs=channel:nixos-unstable nixpkgs.nixpkgs-review -c nixpkgs-review pr 84606
`and works like a charm ++ for including in unstable

I don't know either a way to check all the built functionality but the editor works as it should
