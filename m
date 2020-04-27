From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kafka: Remove old versions
Date: Mon, 27 Apr 2020 06:38:41 +0000
Message-ID: <70207.rc415548811@nixpkgs.nixlore.dev>
In-Reply-To: <70207.patch.b18d19c76afc@nixpkgs.nixlore.dev>
References: <70207@nixpkgs.nixlore.dev> <70207.patch.b18d19c76afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70207#discussion_r415548811
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9671,12 +9671,8 @@ in
> [...]
>  
>    apacheKafka = apacheKafka_2_4;
> -  apacheKafka_0_9 = callPackage ../servers/apache-kafka { majorVersion = "0.9"; };
> -  apacheKafka_0_10 = callPackage ../servers/apache-kafka { majorVersion = "0.10"; };
>    apacheKafka_0_11 = callPackage ../servers/apache-kafka { majorVersion = "0.11"; };
> -  apacheKafka_1_0 = callPackage ../servers/apache-kafka { majorVersion = "1.0"; };
>    apacheKafka_1_1 = callPackage ../servers/apache-kafka { majorVersion = "1.1"; };
> -  apacheKafka_2_0 = callPackage ../servers/apache-kafka { majorVersion = "2.0"; };

Could be added to `pkgs/top-level/aliases.nix`
