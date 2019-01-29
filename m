From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseaudio-dlna: downgrade dep zeroconf to 0.19.1
Date: Tue, 29 Jan 2019 14:51:18 +0000
Message-ID: <54880.rc251864760@nixpkgs.nixlore.dev>
In-Reply-To: <54880.rc251836226@nixpkgs.nixlore.dev>
References: <54880@nixpkgs.nixlore.dev> <54880.rc251836226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54880#discussion_r251864760
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pulseaudio-dlna/default.nix b/pkgs/applications/audio/pulseaudio-dlna/default.nix
> @@ -30,7 +30,7 @@ pythonPackages.buildPythonApplication rec {
>  
>    propagatedBuildInputs = with pythonPackages; [
>      dbus-python docopt requests setproctitle protobuf psutil futures
> -    chardet notify2 netifaces pyroute2 pygobject2 lxml zeroconf ]
> +    chardet notify2 netifaces pyroute2 pygobject2 lxml zeroconf_19 ]

Thanks, I'll do as you said.
