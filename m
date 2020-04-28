From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailspring: init at 1.7.8
Date: Tue, 28 Apr 2020 22:12:57 +0000
Message-ID: <85492.rc416955673@nixpkgs.nixlore.dev>
In-Reply-To: <85492.patch.939f72a8f4dd@nixpkgs.nixlore.dev>
References: <85492@nixpkgs.nixlore.dev> <85492.patch.939f72a8f4dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85492#discussion_r416955673
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26444,4 +26444,6 @@ in
>  
>    jitsi-meet-electron = callPackage ../applications/networking/instant-messengers/jitsi-meet-electron { };
>  
> +  mailspring = callPackage ../applications/networking/mailreaders/mailspring {};

This should be inserted alphabetically-ish. I would probably place it near thunderbird, there might be other mail clients in there? ``all-packages`` is loosely sorted by category then name.
