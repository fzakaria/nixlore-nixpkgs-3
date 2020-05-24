From: "stianlagstad" <stianlagstad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dstask: init at 0.18
Date: Sun, 24 May 2020 10:11:17 +0000
Message-ID: <87383.c633208357@nixpkgs.nixlore.dev>
In-Reply-To: <87383@nixpkgs.nixlore.dev>
References: <87383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87383#issuecomment-633208357
X-GitHub-Login: stianlagstad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@naggie Thanks! Looks like I messed up that build flag [in my change](https://github.com/NixOS/nixpkgs/pull/87383/commits/85388e430f844620cd2f7e8c7de1651dcf9ed643) though. The build log of the new failure:
> flag provided but not defined: -mod

(from <https://logs.nix.ci/?key=nixos/nixpkgs.87383&attempt_id=617729ef-59b3-437b-af72-45c4176daa3f>)
