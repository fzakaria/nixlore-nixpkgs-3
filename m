From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plymouth does not show password prompt with encrypted root
Date: Fri, 06 Mar 2026 09:59:25 +0000
Message-ID: <26722.c4010759357@nixpkgs.nixlore.dev>
In-Reply-To: <26722@nixpkgs.nixlore.dev>
References: <26722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26722#issuecomment-4010759357
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can use `plymouth.use-simpledrm` in kernel params to force it to use that

Great idea! I've used that and it displayed plymouth correctly. I'll have to wait for a few days to see if [the random race condition](https://discourse.nixos.org/t/plymouth-stopped-showing-up-in-nixos-25-11/73136?u=yajo) happens again.
