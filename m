From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cheesecutter: init at unstable-2019-12-06
Date: Sun, 15 Mar 2020 17:24:18 +0000
Message-ID: <82666.rc392694225@nixpkgs.nixlore.dev>
In-Reply-To: <82666.patch.baf747b2340d@nixpkgs.nixlore.dev>
References: <82666@nixpkgs.nixlore.dev> <82666.patch.baf747b2340d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82666#discussion_r392694225
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cheesecutter/default.nix b/pkgs/applications/audio/cheesecutter/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    done
> +  '';
> +
> +  meta = with lib; {
> +    description = "A tracker program for composing music for the SID chip.";
> +    homepage = "https://github.com/theyamo/CheeseCutter/";
> +    license = licenses.gpl2;
> +    platforms = platforms.all;

Always unsure what to pick here. Since it doesn't evaluate on AArch64 because of LDC, I'll adjust it to LDC's platforms later.
