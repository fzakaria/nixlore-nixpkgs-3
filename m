From: "jethrokuan" <jethrokuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] standardnotes: init at 2.3.12
Date: Mon, 29 Oct 2018 08:40:14 +0000
Message-ID: <49370.rc228835557@nixpkgs.nixlore.dev>
In-Reply-To: <49370@nixpkgs.nixlore.dev>
References: <49370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49370#discussion_r228835557
X-GitHub-Login: jethrokuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/standardnotes/standardNotes.nix b/pkgs/applications/editors/standardnotes/standardNotes.nix
> @@ -0,0 +1,30 @@
> [...]
> +   '';
> +
> +
> +  meta = {
> +    description = "File Manager and User Shell for the GNU Project";
> +    homepage = https://standardnotes.org;
> +    license = "AGPL3.0";
> +    maintainers = [ stdenv.lib.maintainers.mgregoire ];

```suggestion
    maintainers = with maintainers; [ mgregoire ];
```

Seems to be the convention
