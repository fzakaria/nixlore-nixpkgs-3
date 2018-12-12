From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Disable nscd caching
Date: Wed, 12 Dec 2018 14:34:25 +0000
Message-ID: <50316.rc241036621@nixpkgs.nixlore.dev>
In-Reply-To: <50316.rc241031928@nixpkgs.nixlore.dev>
References: <50316@nixpkgs.nixlore.dev> <50316.rc241031928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50316#discussion_r241036621
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nscd.conf b/nixos/modules/services/system/nscd.conf
> @@ -4,25 +4,41 @@ paranoia                no
>  debug-level             0
>  
>  enable-cache            passwd          yes

I added this as a comment to `nscd.conf` to clarify
