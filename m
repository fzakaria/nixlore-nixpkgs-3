From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add rubyMinimal
Date: Mon, 16 Dec 2019 12:17:44 +0000
Message-ID: <75566.rc358202162@nixpkgs.nixlore.dev>
In-Reply-To: <75566.rc357783296@nixpkgs.nixlore.dev>
References: <75566@nixpkgs.nixlore.dev> <75566.rc357783296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75566#discussion_r358202162
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9312,6 +9312,20 @@ in
>      ruby_2_5
>      ruby_2_6;
>  
> +  rubyMinimal = ruby.override {
> +    useRailsExpress = false;

We can enable it by default, I have no idea about what any of these options do to be honest :sweat_smile:.
