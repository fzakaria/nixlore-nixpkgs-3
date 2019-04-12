From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk-wave-cleaner: init at 0.22-01
Date: Fri, 12 Apr 2019 12:00:45 +0000
Message-ID: <57870.rc274875042@nixpkgs.nixlore.dev>
In-Reply-To: <57870.patch.477ce3179001@nixpkgs.nixlore.dev>
References: <57870@nixpkgs.nixlore.dev> <57870.patch.477ce3179001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57870#discussion_r274875042
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gtk-wave-cleaner/default.nix b/pkgs/applications/audio/gtk-wave-cleaner/default.nix
> @@ -0,0 +1,59 @@
> +{
> +  fetchFromGitHub,
> +  stdenv, gnumake, autoconf, automake, pkgconfig,
> +  libsndfile, gtk2, fftw,
> +  pulseSupport ? stdenv.config.pulseaudio or false, alsaSupport ? true, 
> +  libpulseaudio ? null, pulseaudio ? null, alsaLib ? null,

```suggestion
  pulseaudio ? null, alsaLib ? null,
```
