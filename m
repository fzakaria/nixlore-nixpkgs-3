From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yggdrasil: init at 0.3.8 and add service module
Date: Thu, 27 Jun 2019 21:16:19 +0000
Message-ID: <63863.rc298373536@nixpkgs.nixlore.dev>
In-Reply-To: <63863.patch.8dd6394cdc88@nixpkgs.nixlore.dev>
References: <63863@nixpkgs.nixlore.dev> <63863.patch.8dd6394cdc88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63863#discussion_r298373536
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/yggdrasil/default.nix b/pkgs/tools/networking/yggdrasil/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "An experiment in scalable routing as an encrypted IPv6 overlay network";
> +    homepage = "https://yggdrasil-network.github.io/";
> +    license = licenses.lgpl3;
> +    maintainers = with maintainers; [ gazally ];
> +    platforms = platforms.linux;

```suggestion
```
