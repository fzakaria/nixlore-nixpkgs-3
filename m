From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Reduce AsciiDoctor closure size
Date: Tue, 07 Jan 2020 19:51:35 +0000
Message-ID: <77149.rc363921672@nixpkgs.nixlore.dev>
In-Reply-To: <77149.patch.1ac11cc1c185@nixpkgs.nixlore.dev>
References: <77149@nixpkgs.nixlore.dev> <77149.patch.1ac11cc1c185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77149#discussion_r363921672
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -315,6 +315,11 @@ in
>      # The ruby build script takes care of this
>      dontUseCmakeConfigure = true;
>  
> +    postInstall = ''

It might be useful for future archeologists to have the commit message also as a comment here.
