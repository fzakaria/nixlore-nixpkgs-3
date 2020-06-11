From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux (and possibly others): missing man-pages when installed via nix-shell
Date: Thu, 11 Jun 2020 14:23:35 +0000
Message-ID: <25483.c642691925@nixpkgs.nixlore.dev>
In-Reply-To: <25483@nixpkgs.nixlore.dev>
References: <25483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25483#issuecomment-642691925
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you try it you'll see
> 
> ```shell
> $ nix-shell -p tmux tmux.man man less --pure
> 
> [nix-shell:~]$ man tmux
> No manual entry for tmux
> ```

This is still reproducible for me today.
