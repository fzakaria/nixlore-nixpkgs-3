From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Backport the noti package to 18.09
Date: Wed, 26 Sep 2018 16:50:10 +0000
Message-ID: <47396.rc220642226@nixpkgs.nixlore.dev>
In-Reply-To: <47396.patch.583a32148cda@nixpkgs.nixlore.dev>
References: <47396@nixpkgs.nixlore.dev> <47396.patch.583a32148cda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47396#discussion_r220642226
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/noti/default.nix b/pkgs/tools/misc/noti/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    longDescription = ''
> +      Monitor a process and trigger a notification.
> +
> +      Never sit and wait for some long-running process to finish. Noti can alert you when it's done. You can receive messages on your computer or phone.
> +    '';
> +    homepage = https://github.com/variadico/noti;
> +    license = licenses.mit;
> +    maintainers = [ maintainers.stites ];

maintainer doesn't exist on 18.09 -> eval error
