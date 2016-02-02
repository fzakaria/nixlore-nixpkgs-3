From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closure-size: nix-serve: include bzip2 on PATH
Date: Tue, 02 Feb 2016 15:23:54 +0000
Message-ID: <12771.c178631180@nixpkgs.nixlore.dev>
In-Reply-To: <12771@nixpkgs.nixlore.dev>
References: <12771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12771#issuecomment-178631180
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually bzip2 should be coming from here: https://github.com/NixOS/nixpkgs/blob/closure-size/nixos/modules/services/networking/nix-serve.nix#L53. Which means we should do the output selection thing in `systemd.services.<foo>.path` as well.
