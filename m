From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] standardnotes: init at 2.3.12
Date: Thu, 08 Nov 2018 08:33:32 +0000
Message-ID: <49370.c436913812@nixpkgs.nixlore.dev>
In-Reply-To: <49370@nixpkgs.nixlore.dev>
References: <49370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49370#issuecomment-436913812
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49370&attempt_id=160f3039-3f84-4bfb-b31b-77e79f784ff8)
> 
> Attempted: standardnotes
> Partial log (click to expand)
> 
> ```
> copying path '/nix/store/fv717vi6byknyfldcp9fd6w0wbbzzhhy-SDL2_mixer-2.0.2' from 'https://cache.nixos.org'...
> copying path '/nix/store/7prxdsid184xx51ig32ifazbv0hnk11k-SDL_mixer-1.2.12' from 'https://cache.nixos.org'...
> copying path '/nix/store/f8scnkmvq1idn4l43hbs8v3kz7yp9zlj-gtk+-2.24.32-dev' from 'https://cache.nixos.org'...
> copying path '/nix/store/8rjszgq9cs948agizbc9i8gav8887myp-libappindicator-gtk2-12.10.0' from 'https://cache.nixos.org'...
> copying path '/nix/store/vlhxpdp12944qp0xhdyb4jnmjlrl4a8a-appimage-run-usr-multi' from 'https://cache.nixos.org'...
> copying path '/nix/store/yiy7yz76rav5mn5c8mvifz0lm3r3g1wp-appimage-run-fhs' from 'https://cache.nixos.org'...
> copying path '/nix/store/8dhhbda05n0r1k8zgdxin3q6qk5x3cl0-appimage-run-init' from 'https://cache.nixos.org'...
> copying path '/nix/store/5mlrr8c4j81zzm0mn4adnil8mbvqip50-appimage-run' from 'https://cache.nixos.org'...
> cannot build derivation '/nix/store/3gmy4ka4b5m04snj9psbxp0g7rjqqv57-standardNotes-2.3.11.drv': 1 dependencies couldn't be built
> error: build of '/nix/store/3gmy4ka4b5m04snj9psbxp0g7rjqqv57-standardNotes-2.3.11.drv' failed
> ```

Hash mismatch
Why do you use "different" (but same) sources btw?
