From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages
Date: Mon, 23 Jan 2017 19:53:46 +0000
Message-ID: <11501.c274598141@nixpkgs.nixlore.dev>
In-Reply-To: <11501@nixpkgs.nixlore.dev>
References: <11501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11501#issuecomment-274598141
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libxcb`, `libX11`/`xproto` is also missing man pages.

Including documentation (especially for libraries) increases the closure size of packages. Is this an argument in play here or is it just by chance? 

Maybe there should be a policy written somewhere?

If the closure size is a concern, is it possible to enable library documentation in a similar way to `environment.enableDebugInfo`?
