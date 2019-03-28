From: "louis-frayser" <louis-frayser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabled Virtual Keyboard at login is stuck afterward
Date: Thu, 28 Mar 2019 05:38:26 +0000
Message-ID: <55423.c477455815@nixpkgs.nixlore.dev>
In-Reply-To: <55423@nixpkgs.nixlore.dev>
References: <55423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55423#issuecomment-477455815
X-GitHub-Login: louis-frayser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, **SDDM**. I have the same problem. The virtual keyboard covers the login dialog. Every time I try to login, the keyboard pops up and blocks the view.  I enabled it once  and don't know how to disable it. 

[frayser@NixOS:~]$ **nix-shell -p nix-info --run "nix-info -m"** 
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/ial8a56ys2rswfq4j2abm3cl99li5b6p-bash-interactive-4.4-p23-dev
copying path '/nix/store/ial8a56ys2rswfq4j2abm3cl99li5b6p-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.108, NixOS, 18.09.2391.918bc442802 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2391.918bc442802"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

![20190327_222841](https://user-images.githubusercontent.com/33744968/55132851-0435a900-50e1-11e9-90f0-4a97a8349fef.png)
--

![ezgif-5-20234cb445f2](https://user-images.githubusercontent.com/33744968/55133862-4e6c5980-50e4-11e9-93bf-f84f08ff6338.gif)
