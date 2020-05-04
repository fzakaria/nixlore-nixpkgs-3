From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meli: init at alpha-0.5.1
Date: Mon, 04 May 2020 19:17:30 +0000
Message-ID: <76519.rc419668339@nixpkgs.nixlore.dev>
In-Reply-To: <76519.rc419641248@nixpkgs.nixlore.dev>
References: <76519@nixpkgs.nixlore.dev> <76519.rc419641248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76519#discussion_r419668339
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/meli/default.nix b/pkgs/applications/networking/mailreaders/meli/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "https://git.meli.delivery/meli/meli.git";
> +    rev = "${version}";
> +    sha256 = "sha256:1y5567hdm1s2s272drxvmp6x4y1jpyl7423iz58hgqcsjm9085zv";
> +  };
> +
> +  cargoSha256 = "sha256:040dfr09bg5z5pn68dy323hcppd599d3f6k7zxqw5f8n4whnlc9y";

I already count more than 300 instances of SRI hashes in Nixpkgs `master` so I thought it would be safe to start using them. Could you share your rationale?
