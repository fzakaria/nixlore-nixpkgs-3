From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Fri, 04 Oct 2019 08:49:10 +0000
Message-ID: <36274.rc331400207@nixpkgs.nixlore.dev>
In-Reply-To: <36274.rc173484778@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev> <36274.rc173484778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#discussion_r331400207
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -595,41 +655,172 @@ sub multiLineList {
> [...]
> +  # Also note that you can emulate PulseAudio API over ALSA for apps
> +  # that refuse to work over ALSA themselves by running them under
> +  # apulse. This way you can run one daemon less which benefits your
> +  # security (some people claim that PulseAudio codebase lacks in
> +  # quality to be connected to untrusted data sources like the browser
> +  # by default).
> +  #
> +  # environment.systemPackages = [ pkgs.apulse ];

I don't think "some people claim"-type information belongs here. I too would prefer a link to a deeper dive.
