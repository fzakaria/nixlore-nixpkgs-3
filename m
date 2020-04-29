From: "toschmidt" <toschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailspring: init at 1.7.8
Date: Wed, 29 Apr 2020 10:13:52 +0000
Message-ID: <85492.rc417207486@nixpkgs.nixlore.dev>
In-Reply-To: <85492.rc416955673@nixpkgs.nixlore.dev>
References: <85492@nixpkgs.nixlore.dev> <85492.rc416955673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85492#discussion_r417207486
X-GitHub-Login: toschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26444,4 +26444,6 @@ in
>  
>    jitsi-meet-electron = callPackage ../applications/networking/instant-messengers/jitsi-meet-electron { };
>  
> +  mailspring = callPackage ../applications/networking/mailreaders/mailspring {};

I placed it near thunderbird and mutt.
