From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq1: 1.10.10 -> 1.10.13
Date: Sat, 05 Dec 2026 19:27:20 +0000
Message-ID: <594509.rc4812921617@nixpkgs.nixlore.dev>
In-Reply-To: <594509.rc4759183125@nixpkgs.nixlore.dev>
References: <594509@nixpkgs.nixlore.dev> <594509.rc4759183125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594509#discussion_r4812921617
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205192720.exznO7_Dy8TazeiGyq2wc9NbSb70yfHeRpvzTSQJZJs@z>

> diff --git a/pkgs/by-name/bi/bisq1/package.nix b/pkgs/by-name/bi/bisq1/package.nix
> @@ -103,9 +109,25 @@ let
>      };
>    };
>  
> +  # The Tor which Bisq runs comes with the .deb; the system's tor is unused.
> +  # The Tor library starts Tor in a session of its own with setsid, which it

I updated the comment.
