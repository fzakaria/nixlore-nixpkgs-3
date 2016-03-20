From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS crashes with two GPT swap parts with same name
Date: Sun, 20 Mar 2016 23:14:33 +0000
Message-ID: <3140.c199057886@nixpkgs.nixlore.dev>
In-Reply-To: <3140@nixpkgs.nixlore.dev>
References: <3140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3140#issuecomment-199057886
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have any swap devices but all my generated hardware-configuration.nix files use `/dev/disk/by-uuid/` paths. Assuming this has been fixed.
