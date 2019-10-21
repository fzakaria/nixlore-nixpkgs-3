From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clfft: init at 2.12.2
Date: Mon, 21 Oct 2019 07:06:33 +0000
Message-ID: <71494.rc336862663@nixpkgs.nixlore.dev>
In-Reply-To: <71494.rc336855828@nixpkgs.nixlore.dev>
References: <71494@nixpkgs.nixlore.dev> <71494.rc336855828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71494#discussion_r336862663
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/clFFT/default.nix b/pkgs/development/libraries/clFFT/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  buildInputs = [ fftw fftwFloat boost166 opencl-clhpp ocl-icd ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Library containing FFT functions written in OpenCL. In addition to GPU devices, the library also supports running on CPU devices to facilitate debugging and heterogeneous programming";

No `longDescription` content is more arbitrary :)
