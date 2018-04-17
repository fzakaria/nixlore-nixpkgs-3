From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: 2.0.0-rc1 -> 2.0.0-rc2
Date: Tue, 17 Apr 2018 19:20:59 +0000
Message-ID: <38886.rc182196970@nixpkgs.nixlore.dev>
In-Reply-To: <38886.rc181593196@nixpkgs.nixlore.dev>
References: <38886@nixpkgs.nixlore.dev> <38886.rc181593196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38886#discussion_r182196970
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/freerdp/default.nix b/pkgs/applications/networking/remote/freerdp/default.nix
> @@ -14,13 +14,13 @@
> [...]
> +  version = "2.0.0-rc2";
>  
>    src = fetchFromGitHub {
>      owner  = "FreeRDP";
>      repo   = "FreeRDP";
>      rev    = version;
> -    sha256 = "0m28n3mq3ax0j6j3ai4pnlx3shg2ap0md0bxlqkhfv6civ9r11nn";
> +    sha256 = "0330f5bxbsg3g3bxvmi1kcf9cs28i091l3ql46aqmb7xjdw3yhav";

That pull request has the same hash I see: https://github.com/NixOS/nixpkgs/pull/39077
