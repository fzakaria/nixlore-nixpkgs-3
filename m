From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fix zathura on stable 17.09
Date: Tue, 27 Feb 2018 16:42:18 +0000
Message-ID: <35880.c368942808@nixpkgs.nixlore.dev>
In-Reply-To: <35880@nixpkgs.nixlore.dev>
References: <35880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35880#issuecomment-368942808
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35880&attempt_id=4ae1500c-4e64-465d-a370-99fe6b4d48a4)

Partial log (click to expand)
```
installing desktop file
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vf76cfr647sxjws1yvk0fndh0z5li079-zathura-ps-0.2.5
shrinking /nix/store/vf76cfr647sxjws1yvk0fndh0z5li079-zathura-ps-0.2.5/lib/ps.so
stripping (with flags -S) in /nix/store/vf76cfr647sxjws1yvk0fndh0z5li079-zathura-ps-0.2.5/lib 
patching script interpreter paths in /nix/store/vf76cfr647sxjws1yvk0fndh0z5li079-zathura-ps-0.2.5
checking for references to /tmp/nix-build-zathura-ps-0.2.5.drv-0 in /nix/store/vf76cfr647sxjws1yvk0fndh0z5li079-zathura-ps-0.2.5...
building path(s) ‘/nix/store/g61nagxak2inr7kvpjbygbpwf554j8xy-zathura-with-plugins-0.3.8’
/nix/store/g61nagxak2inr7kvpjbygbpwf554j8xy-zathura-with-plugins-0.3.8
```
