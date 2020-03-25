From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: fix redirected urls (again)
Date: Wed, 25 Mar 2020 20:15:19 +0000
Message-ID: <82993.rc398140456@nixpkgs.nixlore.dev>
In-Reply-To: <82993.patch.5b49816cf4d1@nixpkgs.nixlore.dev>
References: <82993@nixpkgs.nixlore.dev> <82993.patch.5b49816cf4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82993#discussion_r398140456
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/MMA/default.nix b/pkgs/applications/audio/MMA/default.nix
> @@ -61,7 +61,7 @@
>  
>    meta = {
>      description = "Creates MIDI tracks for a soloist to perform over from a user supplied file containing chords";
> -    homepage =  http://www.mellowood.ca/mma/index.html;
> +    homepage =  https://www.mellowood.ca/mma/index.html;

```suggestion
    homepage =  "https://www.mellowood.ca/mma/index.html";
```
