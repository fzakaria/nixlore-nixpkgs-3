From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shira: drop
Date: Mon, 28 Dec 2026 12:49:35 +0000
Message-ID: <608184.rc5074049380@nixpkgs.nixlore.dev>
In-Reply-To: <608184.patch.3f9a2d5b61d5@nixpkgs.nixlore.dev>
References: <608184@nixpkgs.nixlore.dev> <608184.patch.3f9a2d5b61d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608184#discussion_r5074049380
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228124935.bnpqLsWbL0CP9Jg7vCWRBW2g7ba90BaTuij5ITduzCk@z>

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2630,6 +2630,7 @@ mapAliases {
>    shared_desktop_ontologies = throw "'shared_desktop_ontologies' has been removed as it had been abandoned upstream"; # Added 2025-11-09
>    sharkey = throw "'sharkey' has been dropped as it has not been updated in a sufficiently timely manner considering its attack surface"; # Added 2026-11-14
>    shipyard = throw "'shipyard' has been renamed to/replaced by 'jumppad'"; # Converted to throw 2025-10-27
> +  shira = throw "'shira' has been removed as it is archived upstream. Consider using 'yt-dlp' with --extract-audio, and a seperate program like 'picard' to handle metadata."; # Added 2026-12-27

Common typo

```suggestion
  shira = throw "'shira' has been removed as it is archived upstream. Consider using 'yt-dlp' with --extract-audio, and a separate program like 'picard' to handle metadata."; # Added 2026-12-27
```
