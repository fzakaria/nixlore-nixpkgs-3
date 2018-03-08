From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL: propagate X11 libs even when building statically against them on Darwin
Date: Thu, 08 Mar 2018 15:28:56 +0000
Message-ID: <36514.c371521542@nixpkgs.nixlore.dev>
In-Reply-To: <36514@nixpkgs.nixlore.dev>
References: <36514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36514#issuecomment-371521542
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36514&attempt_id=326021ee-3c8a-445b-ad9a-d22a1adc77d8)

Partial log (click to expand)
```
  /nix/store/yfaxm5a645z9cbjsz23rx0jr4k4pywax-SDL-1.2.15-dev
copying path '/nix/store/6cgcnlddj9f4ldg4zh11br508b117bfb-SDL_image-1.2.12' from 'https://cache.nixos.org'...
copying path '/nix/store/mlpqydsz13a5glcbfin1vz3qk3ihjjyy-SDL_ttf-2.0.11' from 'https://cache.nixos.org'...
copying path '/nix/store/yfaxm5a645z9cbjsz23rx0jr4k4pywax-SDL-1.2.15-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/135kyd2gki19205b2c09dl6h4s9l2xj1-smpeg-svn390' from 'https://cache.nixos.org'...
copying path '/nix/store/sa7v98ksfy4q4nwd9xvr5l8gvx5gm9dv-SDL_mixer-1.2.12' from 'https://cache.nixos.org'...
/nix/store/daijpnf7hpc6309lghxj3926vq4a08vm-SDL-1.2.15
/nix/store/6cgcnlddj9f4ldg4zh11br508b117bfb-SDL_image-1.2.12
/nix/store/mlpqydsz13a5glcbfin1vz3qk3ihjjyy-SDL_ttf-2.0.11
/nix/store/sa7v98ksfy4q4nwd9xvr5l8gvx5gm9dv-SDL_mixer-1.2.12
```
