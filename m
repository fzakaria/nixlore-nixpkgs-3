From: "ookhoi" <ookhoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tmux: fix tmux sha256 hash
Date: Sat, 03 Nov 2018 16:31:29 +0000
Message-ID: <49327.c435601470@nixpkgs.nixlore.dev>
In-Reply-To: <49327@nixpkgs.nixlore.dev>
References: <49327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49327#issuecomment-435601470
X-GitHub-Login: ookhoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ookhoi since upstream seems to have moved the tag, let's pin this to the corresponding upstream git commit instead of the version tag to ensure it's stable:
> 
> ```
> -    rev = version;
> +    rev = "01918cb0170e07288d3aec624516e6470bf5b7fc";
> ```

Sorry for the delay @xeji 
I've replaced `version` with `"01918cb0170e07288d3aec624516e6470bf5b7fc"` and am currently building.
