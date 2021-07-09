From: "freckletonj" <freckletonj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdk-pixbuf depends on shared-mime-info
Date: Fri, 09 Jul 2021 02:13:51 +0000
Message-ID: <39493.c876861622@nixpkgs.nixlore.dev>
In-Reply-To: <39493@nixpkgs.nixlore.dev>
References: <39493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39493#issuecomment-876861622
X-GitHub-Login: freckletonj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For deeper context, here's a ticket I haven't seen mentioned elsewhere yet, same issue: https://github.com/direnv/direnv/issues/785
and a [blog post](https://magnus.therning.org/2021-04-13-nix-shell,-direnv-and-xdg_data_dirs.html)


I'm currently solving this with:
```sh
# in my .bashrc
export XDG_DATA_DIRS=/usr/share/
```
