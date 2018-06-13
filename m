From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: add custom options
Date: Wed, 13 Jun 2018 14:56:49 +0000
Message-ID: <41792.rc195116163@nixpkgs.nixlore.dev>
In-Reply-To: <41792.patch.5b6120a2cd6a@nixpkgs.nixlore.dev>
References: <41792@nixpkgs.nixlore.dev> <41792.patch.5b6120a2cd6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41792#discussion_r195116163
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -290,13 +290,71 @@ in
>          type = types.bool;
>          default = false;
>          description = ''
> -          Specifies whether sshd(8) should look up the remote host name, and to check that the resolved host name for
> +          Specifies whether sshd should look up the remote host name, and to check that the resolved host name for

That `(8)` is desirable there and can just stay there.
