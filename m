From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-mpd: init at version 3.0.0
Date: Sat, 14 Mar 2020 22:30:46 +0000
Message-ID: <80000.rc392624379@nixpkgs.nixlore.dev>
In-Reply-To: <80000.patch.3d5a3f02d606@nixpkgs.nixlore.dev>
References: <80000@nixpkgs.nixlore.dev> <80000.patch.3d5a3f02d606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80000#discussion_r392624379
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/mpd.nix b/pkgs/applications/audio/mopidy/mpd.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  propagatedBuildInputs = [mopidy];
> +
> +  # no tests implemented
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/mopidy/mopidy-mpd;

```suggestion
    homepage = "https://github.com/mopidy/mopidy-mpd";
```
