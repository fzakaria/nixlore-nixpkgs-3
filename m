From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-acp: remove
Date: Tue, 15 Dec 2026 22:03:56 +0000
Message-ID: <602969.rc4937532985@nixpkgs.nixlore.dev>
In-Reply-To: <602969.patch.8f794b2c7995@nixpkgs.nixlore.dev>
References: <602969@nixpkgs.nixlore.dev> <602969.patch.8f794b2c7995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602969#discussion_r4937532985
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215220356.0guOIkJm9N28N9CL3ZWEyimPq86Gmle7WvA6dekoiq8@z>

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -331,6 +331,7 @@ mapAliases {
>    ant-theme = throw "'ant-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
>    antibody = throw "antibody has been removed because it was deprecated and archived upstream. Consider using antidote instead"; # Added 2026-01-16
>    antigravity = warnAlias "'antigravity' has been renamed to 'antigravity-ide'" antigravity-ide; # Added 2026-05-20
> +  antigravity-acp = throw "antigravity-acp has been deprecated by the Google Antigravity team in favour of antigravity-cli. Use 'antigravity-cli acp --process-per-session' instead. See https://github.com/agentclientprotocol/registry/blob/main/antigravity-acp/agent.json for more info."; # Added 2026-12-16

The link doesn't really serve much of a purpose.
