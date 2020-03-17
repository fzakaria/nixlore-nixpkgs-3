From: "Tomahna" <Tomahna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-mpd: init at version 3.0.0
Date: Tue, 17 Mar 2020 20:00:23 +0000
Message-ID: <80000.rc393935378@nixpkgs.nixlore.dev>
In-Reply-To: <80000.rc392624434@nixpkgs.nixlore.dev>
References: <80000@nixpkgs.nixlore.dev> <80000.rc392624434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80000#discussion_r393935378
X-GitHub-Login: Tomahna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/mpd.nix b/pkgs/applications/audio/mopidy/mpd.nix
> @@ -0,0 +1,23 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0prjli4352521igcsfcgmk97jmzgbfy4ik8hnli37wgvv252wiac";
> +  };
> +
> +  propagatedBuildInputs = [mopidy];
> +
> +  # no tests implemented
> +  doCheck = false;

Done
