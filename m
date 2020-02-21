From: "brettlyons" <brettlyons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.notational-fzf-vim: patch plugin to fix missing runtime dependency
Date: Fri, 21 Feb 2020 22:30:49 +0000
Message-ID: <80657.c589864503@nixpkgs.nixlore.dev>
In-Reply-To: <80657@nixpkgs.nixlore.dev>
References: <80657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80657#issuecomment-589864503
X-GitHub-Login: brettlyons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I'm not sure if this adds rg to the path, I do know that the plugin runs execute!("rg") rather than having it coded in, so adding ripgrep to PATH made the most sense to me.  Idk if buildinputs does that, or if something else is necessary?
